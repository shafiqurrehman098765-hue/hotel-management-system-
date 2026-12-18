-- =====================================================================
-- Hotel Management System  |  Databases & Big Data assessment
-- File    : 03_insert_queries.sql
-- Purpose : Demonstrates INSERT statements (single row, multi-row,
--           INSERT ... SELECT, and a multi-step booking in a transaction)
-- Run after: 01_schema.sql and 02_sample_data.sql
-- =====================================================================

-- I01 | Insert a single new guest (RETURNING shows the generated ID)
INSERT INTO guests (first_name, last_name, email, phone, country, date_registered)
VALUES ('Nadia', 'Karim', 'nadia.karim@example.com', '+20 100 555 0125', 'Egypt', '2026-12-18')
RETURNING guest_id, first_name, last_name, email, country;

-- I02 | Insert several guests with one statement
INSERT INTO guests (first_name, last_name, email, phone, country, date_registered)
VALUES ('Pieter', 'van Dijk', 'pieter.vandijk@example.com', '+31 6 5550 0126', 'Netherlands', '2026-12-18'),
       ('Zainab', 'Ali',      'zainab.ali@example.com',      '+234 803 555 0127', 'Nigeria',     '2026-12-18')
RETURNING guest_id, first_name, last_name, country;

-- I03 | Pre-check: which Family Suites are free from 2026-12-29 to 2027-01-02?
--       A room is free when no non-cancelled reservation overlaps the dates.
SELECT r.room_number, rt.type_name, rt.base_price
FROM rooms r
JOIN room_types rt ON rt.room_type_id = r.room_type_id
WHERE rt.type_name = 'Family Suite'
  AND r.status <> 'Maintenance'
  AND NOT EXISTS (
        SELECT 1
        FROM reservation_rooms rr
        JOIN reservations x ON x.reservation_id = rr.reservation_id
        WHERE rr.room_id = r.room_id
          AND x.status <> 'Cancelled'
          AND x.check_in_date  < DATE '2027-01-02'
          AND x.check_out_date > DATE '2026-12-29')
ORDER BY r.room_number;

-- I04 | Create a complete booking for the new guest as ONE transaction:
--       reservation -> room -> extra service -> deposit payment.
BEGIN;

INSERT INTO reservations (guest_id, staff_id, booking_date, check_in_date, check_out_date, num_guests, special_requests)
VALUES ((SELECT guest_id FROM guests WHERE email = 'nadia.karim@example.com'),
        3, '2026-12-18', '2026-12-29', '2027-01-02', 3, 'Baby cot required')
RETURNING reservation_id, guest_id, check_in_date, check_out_date, status;

-- INSERT ... SELECT : room 402 at the high-season rate (base price + 20%)
INSERT INTO reservation_rooms (reservation_id, room_id, nightly_rate)
SELECT r.reservation_id, rm.room_id, ROUND(rt.base_price * 1.20, 2)
FROM reservations r
JOIN guests g       ON g.guest_id = r.guest_id
CROSS JOIN rooms rm
JOIN room_types rt  ON rt.room_type_id = rm.room_type_id
WHERE g.email = 'nadia.karim@example.com'
  AND r.check_in_date = '2026-12-29'
  AND rm.room_number = '402'
RETURNING reservation_id, room_id, nightly_rate;

-- Airport transfer on arrival, priced from the services table
INSERT INTO reservation_services (reservation_id, service_id, service_date, quantity, unit_price_charged)
SELECT r.reservation_id, s.service_id, DATE '2026-12-29', 1, s.unit_price
FROM reservations r
JOIN guests g ON g.guest_id = r.guest_id
CROSS JOIN services s
WHERE g.email = 'nadia.karim@example.com'
  AND r.check_in_date = '2026-12-29'
  AND s.service_name = 'Airport Transfer'
RETURNING reservation_service_id, reservation_id, service_id, quantity, unit_price_charged;

-- Deposit = 30% of the room charges, calculated by the database
INSERT INTO payments (reservation_id, amount, payment_date, payment_method)
SELECT rr.reservation_id,
       ROUND(0.30 * SUM(rr.nightly_rate * (r.check_out_date - r.check_in_date)), 2),
       DATE '2026-12-18',
       'Credit Card'
FROM reservation_rooms rr
JOIN reservations r ON r.reservation_id = rr.reservation_id
JOIN guests g       ON g.guest_id = r.guest_id
WHERE g.email = 'nadia.karim@example.com'
  AND r.check_in_date = '2026-12-29'
GROUP BY rr.reservation_id
RETURNING payment_id, reservation_id, amount, payment_date, payment_method;

COMMIT;

-- I05 | Verify the new booking (reservation, room, nights, room charge, deposit)
SELECT r.reservation_id,
       g.first_name || ' ' || g.last_name   AS guest,
       rm.room_number,
       rt.type_name,
       r.check_in_date,
       r.check_out_date,
       (r.check_out_date - r.check_in_date) AS nights,
       rr.nightly_rate,
       rr.nightly_rate * (r.check_out_date - r.check_in_date) AS room_charge,
       (SELECT SUM(p.amount) FROM payments p WHERE p.reservation_id = r.reservation_id) AS deposit_paid
FROM reservations r
JOIN guests g            ON g.guest_id = r.guest_id
JOIN reservation_rooms rr ON rr.reservation_id = r.reservation_id
JOIN rooms rm            ON rm.room_id = rr.room_id
JOIN room_types rt       ON rt.room_type_id = rm.room_type_id
WHERE g.email = 'nadia.karim@example.com';
