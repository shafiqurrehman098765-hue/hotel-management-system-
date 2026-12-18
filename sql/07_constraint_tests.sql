-- =====================================================================
-- Hotel Management System  |  Databases & Big Data assessment
-- File    : 07_constraint_tests.sql
-- Purpose : Tests that the database REJECTS invalid data, then runs
--           integrity checks that must return zero rows.
-- Run after: 06_delete_queries.sql
-- Note    : Every statement in part A is expected to FAIL with an error.
--           In psql the script continues after an error.
-- =====================================================================

-- ############ A. INVALID STATEMENTS (each must be rejected) ##########

-- T01 | Duplicate e-mail address -> UNIQUE violation
INSERT INTO guests (first_name, last_name, email, country)
VALUES ('Test', 'Duplicate', 'amelia.hartley@example.com', 'United Kingdom');

-- T02 | Check-out before check-in -> CHECK constraint chk_dates_order
INSERT INTO reservations (guest_id, staff_id, booking_date, check_in_date, check_out_date, num_guests)
VALUES (1, 3, '2026-12-18', '2027-02-10', '2027-02-05', 2);

-- T03 | Invalid reservation status -> CHECK constraint on status
INSERT INTO reservations (guest_id, staff_id, booking_date, check_in_date, check_out_date, num_guests, status)
VALUES (1, 3, '2026-12-18', '2027-02-10', '2027-02-12', 2, 'Pending');

-- T04 | Negative payment amount -> CHECK constraint on amount
INSERT INTO payments (reservation_id, amount, payment_date, payment_method)
VALUES (1, -50.00, '2026-12-18', 'Cash');

-- T05 | Reservation for a guest that does not exist -> FOREIGN KEY violation
INSERT INTO reservations (guest_id, staff_id, booking_date, check_in_date, check_out_date, num_guests)
VALUES (9999, 3, '2026-12-18', '2027-02-10', '2027-02-12', 2);

-- T06 | Delete a guest who has reservations -> FOREIGN KEY violation (RESTRICT)
DELETE FROM guests WHERE guest_id = 1;

-- T07 | Delete a reservation that already has payments -> FOREIGN KEY violation
DELETE FROM reservations WHERE reservation_id = 1;

-- T08 | Same room twice in one reservation -> PRIMARY KEY violation
INSERT INTO reservation_rooms (reservation_id, room_id, nightly_rate)
VALUES (1, 8, 165.00);

-- ########## B. INTEGRITY CHECKS (each must return zero rows) #########

-- C01 | Double bookings: two non-cancelled reservations holding the same room on overlapping dates
SELECT rr1.room_id, r1.reservation_id AS reservation_a, r2.reservation_id AS reservation_b
FROM reservation_rooms rr1
JOIN reservations r1      ON r1.reservation_id = rr1.reservation_id
JOIN reservation_rooms rr2 ON rr2.room_id = rr1.room_id
                          AND rr2.reservation_id > rr1.reservation_id
JOIN reservations r2      ON r2.reservation_id = rr2.reservation_id
WHERE r1.status <> 'Cancelled' AND r2.status <> 'Cancelled'
  AND r1.check_in_date < r2.check_out_date
  AND r2.check_in_date < r1.check_out_date;

-- C02 | Reservations with more guests than the assigned rooms can hold
SELECT r.reservation_id, r.num_guests, SUM(rt.max_occupancy) AS capacity
FROM reservations r
JOIN reservation_rooms rr ON rr.reservation_id = r.reservation_id
JOIN rooms rm             ON rm.room_id = rr.room_id
JOIN room_types rt        ON rt.room_type_id = rm.room_type_id
GROUP BY r.reservation_id, r.num_guests
HAVING r.num_guests > SUM(rt.max_occupancy);

-- C03 | Completed stays that still have an unpaid balance
SELECT reservation_id, grand_total, amount_paid, balance_due
FROM v_reservation_bill
WHERE status = 'Checked-Out' AND balance_due <> 0;

-- C04 | Reservations without any room assigned (excluding cancelled ones)
SELECT r.reservation_id, r.status
FROM reservations r
LEFT JOIN reservation_rooms rr ON rr.reservation_id = r.reservation_id
WHERE rr.reservation_id IS NULL AND r.status <> 'Cancelled';

-- C05 | Services used outside the dates of their stay
SELECT rs.reservation_service_id, rs.reservation_id, rs.service_date
FROM reservation_services rs
JOIN reservations r ON r.reservation_id = rs.reservation_id
WHERE rs.service_date < r.check_in_date OR rs.service_date > r.check_out_date;

-- C06 | Rooms marked 'Occupied' without a matching Checked-In reservation
SELECT rm.room_number, rm.status
FROM rooms rm
WHERE rm.status = 'Occupied'
  AND NOT EXISTS (SELECT 1
                  FROM reservation_rooms rr
                  JOIN reservations r ON r.reservation_id = rr.reservation_id
                  WHERE rr.room_id = rm.room_id AND r.status = 'Checked-In');
