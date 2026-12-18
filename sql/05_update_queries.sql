-- =====================================================================
-- Hotel Management System  |  Databases & Big Data assessment
-- File    : 05_update_queries.sql
-- Purpose : Demonstrates UPDATE statements (each followed by a check)
-- Run after: 04_select_queries.sql  (needs the view v_reservation_bill)
-- =====================================================================

-- U01 | Check a guest in: reservation 26 (arrives today, 2026-12-18) becomes
--       'Checked-In' and its room becomes 'Occupied' - in one transaction.
SELECT r.reservation_id, r.status AS reservation_status, rm.room_number, rm.status AS room_status
FROM reservations r
JOIN reservation_rooms rr ON rr.reservation_id = r.reservation_id
JOIN rooms rm             ON rm.room_id = rr.room_id
WHERE r.reservation_id = 26;                      -- BEFORE

BEGIN;
UPDATE reservations SET status = 'Checked-In' WHERE reservation_id = 26;
UPDATE rooms
SET    status = 'Occupied'
WHERE  room_id IN (SELECT room_id FROM reservation_rooms WHERE reservation_id = 26);
COMMIT;

SELECT r.reservation_id, r.status AS reservation_status, rm.room_number, rm.status AS room_status
FROM reservations r
JOIN reservation_rooms rr ON rr.reservation_id = r.reservation_id
JOIN rooms rm             ON rm.room_id = rr.room_id
WHERE r.reservation_id = 26;                      -- AFTER

-- U02 | Check a guest out: reservation 24 (leaves 2026-12-19). The status
--       changes, the room goes to housekeeping ('Cleaning') and the unpaid
--       balance is collected. The balance comes from the view.
SELECT reservation_id, grand_total, amount_paid, balance_due
FROM v_reservation_bill WHERE reservation_id = 24;   -- BEFORE

BEGIN;
INSERT INTO payments (reservation_id, amount, payment_date, payment_method)
SELECT reservation_id, balance_due, DATE '2026-12-19', 'Credit Card'
FROM v_reservation_bill
WHERE reservation_id = 24 AND balance_due > 0;

UPDATE reservations SET status = 'Checked-Out' WHERE reservation_id = 24;
UPDATE rooms
SET    status = 'Cleaning'
WHERE  room_id IN (SELECT room_id FROM reservation_rooms WHERE reservation_id = 24);
COMMIT;

SELECT b.reservation_id, b.status, b.grand_total, b.amount_paid, b.balance_due, rm.room_number, rm.status AS room_status
FROM v_reservation_bill b
JOIN reservation_rooms rr ON rr.reservation_id = b.reservation_id
JOIN rooms rm             ON rm.room_id = rr.room_id
WHERE b.reservation_id = 24;                      -- AFTER

-- U03 | Housekeeping has finished: every room in 'Cleaning' becomes 'Available'
--       (multi-row UPDATE)
SELECT room_number, status FROM rooms WHERE status = 'Cleaning' ORDER BY room_number;   -- BEFORE

UPDATE rooms SET status = 'Available' WHERE status = 'Cleaning'
RETURNING room_number, status;

-- U04 | Maintenance has repaired room 304, so it can be sold again
UPDATE rooms SET status = 'Available'
WHERE room_number = '304' AND status = 'Maintenance'
RETURNING room_number, status;

-- U05 | Price change: Spa Massage rises by 8%.
--       Historical charges keep their original price (unit_price_charged).
UPDATE services
SET    unit_price = ROUND(unit_price * 1.08, 2)
WHERE  service_name = 'Spa Massage'
RETURNING service_id, service_name, unit_price;

SELECT s.service_name,
       s.unit_price                     AS current_list_price,
       rs.unit_price_charged            AS price_charged_in_past_booking,
       rs.reservation_id
FROM services s
JOIN reservation_services rs ON rs.service_id = s.service_id
WHERE s.service_name = 'Spa Massage'
ORDER BY rs.reservation_id
LIMIT 3;

-- U06 | Correct a guest's contact details
UPDATE guests
SET    phone = '+20 100 555 0199', email = 'nadia.karim@mail.example.com'
WHERE  email = 'nadia.karim@example.com'
RETURNING guest_id, first_name, last_name, phone, email;

-- U07 | Salary review: +5% for Front Desk staff earning less than 2,700
UPDATE staff
SET    monthly_salary = ROUND(monthly_salary * 1.05, 2)
WHERE  department_id = (SELECT department_id FROM departments WHERE department_name = 'Front Desk')
  AND  monthly_salary < 2700
RETURNING staff_id, first_name, last_name, job_title, monthly_salary;
