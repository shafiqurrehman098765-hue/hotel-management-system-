-- =====================================================================
-- Hotel Management System  |  Databases & Big Data assessment
-- File    : 04_select_queries.sql
-- Purpose : SELECT, JOIN, GROUP BY, aggregate and advanced queries
-- Run after: 03_insert_queries.sql
-- Notes   : The demonstration "current date" is fixed at 2026-12-18 so the
--           results are reproducible whenever the script is run.
--           Room charge = nightly_rate x number of nights.
-- =====================================================================

-- ######################## A. BASIC SELECT ############################

-- Q01 | All room types ordered by price (SELECT, ORDER BY)
SELECT room_type_id, type_name, base_price, max_occupancy
FROM room_types
ORDER BY base_price;

-- Q02 | Available rooms on floors 3 and 4 (WHERE, AND, BETWEEN)
SELECT room_number, floor, status
FROM rooms
WHERE status = 'Available'
  AND floor BETWEEN 3 AND 4
ORDER BY room_number;

-- Q03 | Guests from selected countries (IN, ORDER BY)
SELECT guest_id, first_name, last_name, country
FROM guests
WHERE country IN ('United Arab Emirates', 'Germany', 'Ireland', 'Canada')
ORDER BY country, last_name;

-- Q04 | Reservations whose special request mentions "room" (ILIKE pattern match)
SELECT reservation_id, guest_id, check_in_date, status, special_requests
FROM reservations
WHERE special_requests ILIKE '%room%'
ORDER BY reservation_id;

-- Q05 | Stays starting between 15 and 31 December 2026 (date range, ORDER BY)
SELECT reservation_id, guest_id, check_in_date, check_out_date, num_guests, status
FROM reservations
WHERE check_in_date BETWEEN '2026-12-15' AND '2026-12-31'
ORDER BY check_in_date, reservation_id;

-- ############################ B. JOINS ###############################

-- Q06 | INNER JOIN across five tables: current and upcoming stays
SELECT r.reservation_id,
       g.first_name || ' ' || g.last_name AS guest,
       rm.room_number,
       rt.type_name,
       r.check_in_date,
       r.check_out_date,
       r.status
FROM reservations r
JOIN guests g             ON g.guest_id = r.guest_id
JOIN reservation_rooms rr ON rr.reservation_id = r.reservation_id
JOIN rooms rm             ON rm.room_id = rr.room_id
JOIN room_types rt        ON rt.room_type_id = rm.room_type_id
WHERE r.status IN ('Checked-In', 'Confirmed')
ORDER BY r.check_in_date, rm.room_number;

-- Q07 | LEFT JOIN: registered guests who have never made a reservation
SELECT g.guest_id, g.first_name, g.last_name, g.country, g.date_registered
FROM guests g
LEFT JOIN reservations r ON r.guest_id = g.guest_id
WHERE r.reservation_id IS NULL
ORDER BY g.guest_id;

-- Q08 | SELF JOIN: every employee with the name of their supervisor
SELECT s.staff_id,
       s.first_name || ' ' || s.last_name AS employee,
       s.job_title,
       COALESCE(b.first_name || ' ' || b.last_name, '(none - top of hierarchy)') AS supervisor
FROM staff s
LEFT JOIN staff b ON b.staff_id = s.supervisor_id
ORDER BY s.staff_id;

-- Q09 | LEFT JOIN: services that have never been used
SELECT s.service_id, s.service_name, s.category, s.unit_price
FROM services s
LEFT JOIN reservation_services rs ON rs.service_id = s.service_id
WHERE rs.reservation_service_id IS NULL;

-- Q10 | Itemised services for reservation 10 (JOIN with calculated column)
SELECT rs.service_date,
       s.service_name,
       rs.quantity,
       rs.unit_price_charged,
       rs.quantity * rs.unit_price_charged AS line_total
FROM reservation_services rs
JOIN services s ON s.service_id = rs.service_id
WHERE rs.reservation_id = 10
ORDER BY rs.service_date, s.service_name;

-- ################ C. GROUP BY AND AGGREGATE FUNCTIONS ################

-- Q11 | Number of rooms per room type (COUNT, GROUP BY)
SELECT rt.type_name,
       COUNT(rm.room_id) AS number_of_rooms,
       rt.base_price,
       rt.max_occupancy
FROM room_types rt
LEFT JOIN rooms rm ON rm.room_type_id = rt.room_type_id
GROUP BY rt.room_type_id, rt.type_name, rt.base_price, rt.max_occupancy
ORDER BY rt.base_price;

-- Q12 | Reservations per status (COUNT, GROUP BY)
SELECT status, COUNT(*) AS reservations
FROM reservations
GROUP BY status
ORDER BY reservations DESC;

-- Q13 | Salary statistics per department (COUNT, AVG, MIN, MAX, SUM)
SELECT d.department_name,
       COUNT(s.staff_id)                 AS employees,
       ROUND(AVG(s.monthly_salary), 2)   AS avg_salary,
       MIN(s.monthly_salary)             AS min_salary,
       MAX(s.monthly_salary)             AS max_salary,
       SUM(s.monthly_salary)             AS monthly_payroll
FROM departments d
JOIN staff s ON s.department_id = d.department_id
GROUP BY d.department_name
ORDER BY monthly_payroll DESC;

-- Q14 | Room revenue per month of check-in, completed stays only (SUM, GROUP BY)
SELECT TO_CHAR(r.check_in_date, 'YYYY-MM') AS month,
       COUNT(DISTINCT r.reservation_id)    AS stays,
       SUM(rr.nightly_rate * (r.check_out_date - r.check_in_date)) AS room_revenue
FROM reservations r
JOIN reservation_rooms rr ON rr.reservation_id = r.reservation_id
WHERE r.status = 'Checked-Out'
GROUP BY TO_CHAR(r.check_in_date, 'YYYY-MM')
ORDER BY month;

-- Q15 | Revenue and demand per room type, completed stays (SUM, AVG, COUNT)
SELECT rt.type_name,
       COUNT(*)                                                     AS bookings,
       SUM(r.check_out_date - r.check_in_date)                      AS room_nights,
       ROUND(AVG(rr.nightly_rate), 2)                               AS avg_nightly_rate,
       SUM(rr.nightly_rate * (r.check_out_date - r.check_in_date))  AS room_revenue
FROM reservations r
JOIN reservation_rooms rr ON rr.reservation_id = r.reservation_id
JOIN rooms rm             ON rm.room_id = rr.room_id
JOIN room_types rt        ON rt.room_type_id = rm.room_type_id
WHERE r.status = 'Checked-Out'
GROUP BY rt.type_name
ORDER BY room_revenue DESC;

-- Q16 | Service revenue per category, only categories above 500 (GROUP BY ... HAVING)
SELECT s.category,
       COUNT(*)                                   AS lines_sold,
       SUM(rs.quantity)                           AS units_sold,
       SUM(rs.quantity * rs.unit_price_charged)   AS service_revenue,
       MAX(rs.quantity * rs.unit_price_charged)   AS largest_line
FROM reservation_services rs
JOIN services s ON s.service_id = rs.service_id
GROUP BY s.category
HAVING SUM(rs.quantity * rs.unit_price_charged) > 500
ORDER BY service_revenue DESC;

-- Q17 | Payments per method (COUNT, SUM, AVG)
SELECT payment_method,
       COUNT(*)              AS payments,
       SUM(amount)           AS total_received,
       ROUND(AVG(amount), 2) AS average_payment
FROM payments
GROUP BY payment_method
ORDER BY total_received DESC;

-- Q18 | Returning guests: two or more completed stays (GROUP BY ... HAVING)
SELECT g.guest_id,
       g.first_name || ' ' || g.last_name AS guest,
       COUNT(*)                           AS completed_stays,
       MIN(r.check_in_date)               AS first_stay,
       MAX(r.check_in_date)               AS latest_stay
FROM guests g
JOIN reservations r ON r.guest_id = g.guest_id
WHERE r.status = 'Checked-Out'
GROUP BY g.guest_id, g.first_name, g.last_name
HAVING COUNT(*) >= 2
ORDER BY completed_stays DESC, guest;

-- Q19 | Reservations handled per employee, including those with none (LEFT JOIN + COUNT)
SELECT s.first_name || ' ' || s.last_name AS employee,
       d.department_name,
       COUNT(r.reservation_id)            AS reservations_handled
FROM staff s
JOIN departments d       ON d.department_id = s.department_id
LEFT JOIN reservations r ON r.staff_id = s.staff_id
GROUP BY s.staff_id, s.first_name, s.last_name, d.department_name
ORDER BY reservations_handled DESC, employee;

-- Q20 | Length-of-stay categories (CASE expression with GROUP BY)
SELECT CASE
           WHEN (check_out_date - check_in_date) <= 2 THEN '1-2 nights (short)'
           WHEN (check_out_date - check_in_date) <= 4 THEN '3-4 nights (medium)'
           ELSE '5+ nights (long)'
       END AS stay_category,
       COUNT(*) AS reservations,
       ROUND(AVG(check_out_date - check_in_date), 1) AS avg_nights
FROM reservations
WHERE status <> 'Cancelled'
GROUP BY 1
ORDER BY MIN(check_out_date - check_in_date);

-- ######################## D. ADVANCED QUERIES ########################

-- Q21 | Create a VIEW that calculates the bill of every non-cancelled reservation
--       (room charges + service charges - payments). Uses CTEs inside the view.
CREATE VIEW v_reservation_bill AS
WITH room_charges AS (
    SELECT rr.reservation_id,
           SUM(rr.nightly_rate * (r.check_out_date - r.check_in_date)) AS room_total
    FROM reservation_rooms rr
    JOIN reservations r ON r.reservation_id = rr.reservation_id
    GROUP BY rr.reservation_id
), service_charges AS (
    SELECT reservation_id, SUM(quantity * unit_price_charged) AS service_total
    FROM reservation_services
    GROUP BY reservation_id
), paid AS (
    SELECT reservation_id, SUM(amount) AS paid_total
    FROM payments
    GROUP BY reservation_id
)
SELECT r.reservation_id,
       r.guest_id,
       r.status,
       COALESCE(rc.room_total, 0)                                      AS room_total,
       COALESCE(sc.service_total, 0)                                   AS service_total,
       COALESCE(rc.room_total, 0) + COALESCE(sc.service_total, 0)      AS grand_total,
       COALESCE(p.paid_total, 0)                                       AS amount_paid,
       COALESCE(rc.room_total, 0) + COALESCE(sc.service_total, 0)
         - COALESCE(p.paid_total, 0)                                   AS balance_due
FROM reservations r
LEFT JOIN room_charges    rc ON rc.reservation_id = r.reservation_id
LEFT JOIN service_charges sc ON sc.reservation_id = r.reservation_id
LEFT JOIN paid            p  ON p.reservation_id  = r.reservation_id
WHERE r.status <> 'Cancelled';

-- Q22 | Outstanding balances of current and upcoming stays (query on the view)
SELECT b.reservation_id,
       g.first_name || ' ' || g.last_name AS guest,
       b.status,
       b.grand_total,
       b.amount_paid,
       b.balance_due
FROM v_reservation_bill b
JOIN guests g ON g.guest_id = b.guest_id
WHERE b.balance_due > 0
ORDER BY b.balance_due DESC;

-- Q23 | Scalar subquery: completed stays with room charges above the average
SELECT b.reservation_id,
       g.first_name || ' ' || g.last_name AS guest,
       b.room_total,
       (SELECT ROUND(AVG(room_total), 2) FROM v_reservation_bill WHERE status = 'Checked-Out') AS average_room_total
FROM v_reservation_bill b
JOIN guests g ON g.guest_id = b.guest_id
WHERE b.status = 'Checked-Out'
  AND b.room_total > (SELECT AVG(room_total) FROM v_reservation_bill WHERE status = 'Checked-Out')
ORDER BY b.room_total DESC;

-- Q24 | EXISTS subquery: guests who have bought a Spa Massage
SELECT g.guest_id, g.first_name, g.last_name, g.country
FROM guests g
WHERE EXISTS (
        SELECT 1
        FROM reservations r
        JOIN reservation_services rs ON rs.reservation_id = r.reservation_id
        JOIN services s              ON s.service_id = rs.service_id
        WHERE r.guest_id = g.guest_id
          AND s.service_name = 'Spa Massage')
ORDER BY g.last_name;

-- Q25 | CTE + window function: top 5 guests by spend with RANK and share of total
WITH guest_spend AS (
    SELECT g.guest_id,
           g.first_name || ' ' || g.last_name AS guest,
           SUM(b.grand_total)                 AS total_spend
    FROM v_reservation_bill b
    JOIN guests g ON g.guest_id = b.guest_id
    WHERE b.status IN ('Checked-Out', 'Checked-In')
    GROUP BY g.guest_id, g.first_name, g.last_name
)
SELECT RANK() OVER (ORDER BY total_spend DESC)                     AS spend_rank,
       guest,
       total_spend,
       ROUND(100 * total_spend / SUM(total_spend) OVER (), 1)      AS pct_of_total
FROM guest_spend
ORDER BY spend_rank, guest
LIMIT 5;

-- Q26 | Window function: monthly room revenue with a running (cumulative) total
WITH monthly AS (
    SELECT TO_CHAR(r.check_in_date, 'YYYY-MM') AS month,
           SUM(rr.nightly_rate * (r.check_out_date - r.check_in_date)) AS revenue
    FROM reservations r
    JOIN reservation_rooms rr ON rr.reservation_id = r.reservation_id
    WHERE r.status = 'Checked-Out'
    GROUP BY TO_CHAR(r.check_in_date, 'YYYY-MM')
)
SELECT month,
       revenue,
       SUM(revenue) OVER (ORDER BY month) AS running_total
FROM monthly
ORDER BY month;

-- Q27 | Room availability search for 24-27 Dec 2026 (NOT EXISTS, correlated subquery)
--       Two reservations overlap when each starts before the other ends.
SELECT rm.room_number, rt.type_name, rt.max_occupancy, rt.base_price
FROM rooms rm
JOIN room_types rt ON rt.room_type_id = rm.room_type_id
WHERE rm.status <> 'Maintenance'
  AND NOT EXISTS (
        SELECT 1
        FROM reservation_rooms rr
        JOIN reservations x ON x.reservation_id = rr.reservation_id
        WHERE rr.room_id = rm.room_id
          AND x.status <> 'Cancelled'
          AND x.check_in_date  < DATE '2026-12-27'
          AND x.check_out_date > DATE '2026-12-24')
ORDER BY rt.base_price, rm.room_number;

-- Q28 | Daily booked occupancy, 15-31 Dec 2026 (CTE, generate_series, LEFT JOIN, scalar subquery)
--       occupancy = rooms occupied that night / total rooms. A guest occupies
--       a room on every night from check-in up to (not including) check-out.
WITH days AS (
    SELECT d::date AS day
    FROM generate_series(DATE '2026-12-15', DATE '2026-12-31', INTERVAL '1 day') AS g(d)
)
SELECT days.day,
       COUNT(rr.room_id)                                                   AS rooms_occupied,
       ROUND(100.0 * COUNT(rr.room_id) / (SELECT COUNT(*) FROM rooms), 1)  AS occupancy_pct
FROM days
LEFT JOIN reservations r       ON r.status <> 'Cancelled'
                              AND days.day >= r.check_in_date
                              AND days.day <  r.check_out_date
LEFT JOIN reservation_rooms rr ON rr.reservation_id = r.reservation_id
GROUP BY days.day
ORDER BY days.day;

-- Q29 | Financial summary of all non-cancelled reservations (aggregates on the view)
SELECT COUNT(*)                 AS reservations,
       SUM(room_total)          AS room_revenue,
       SUM(service_total)       AS service_revenue,
       SUM(grand_total)         AS total_billed,
       SUM(amount_paid)         AS total_received,
       SUM(balance_due)         AS total_outstanding
FROM v_reservation_bill;
