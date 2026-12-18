-- =====================================================================
-- Hotel Management System  |  Databases & Big Data assessment
-- File    : 06_delete_queries.sql
-- Purpose : Demonstrates DELETE statements and cascading deletes
-- Run after: 05_update_queries.sql
-- =====================================================================

-- D01 | Delete one cancelled reservation. Its row in reservation_rooms is
--       removed automatically (ON DELETE CASCADE).
SELECT 'before' AS moment,
       (SELECT COUNT(*) FROM reservations      WHERE reservation_id = 21) AS reservation_rows,
       (SELECT COUNT(*) FROM reservation_rooms WHERE reservation_id = 21) AS room_link_rows;

DELETE FROM reservations
WHERE reservation_id = 21 AND status = 'Cancelled'
RETURNING reservation_id, status;

SELECT 'after' AS moment,
       (SELECT COUNT(*) FROM reservations      WHERE reservation_id = 21) AS reservation_rows,
       (SELECT COUNT(*) FROM reservation_rooms WHERE reservation_id = 21) AS room_link_rows;

-- D02 | Delete every remaining cancelled reservation that has no payments
--       (DELETE with a NOT EXISTS subquery)
DELETE FROM reservations r
WHERE r.status = 'Cancelled'
  AND NOT EXISTS (SELECT 1 FROM payments p WHERE p.reservation_id = r.reservation_id)
RETURNING r.reservation_id, r.guest_id, r.check_in_date;

-- D03 | Remove a service that has never been used (found earlier by query Q09)
DELETE FROM services s
WHERE s.service_name = 'Conference Room Hire'
  AND NOT EXISTS (SELECT 1 FROM reservation_services rs WHERE rs.service_id = s.service_id)
RETURNING service_id, service_name;

-- D04 | Guest data-removal request: delete a registered guest who never booked
DELETE FROM guests g
WHERE g.email = 'hyejin.park@example.com'
  AND NOT EXISTS (SELECT 1 FROM reservations r WHERE r.guest_id = g.guest_id)
RETURNING guest_id, first_name, last_name;

-- D05 | Check the result: row counts after the deletions
SELECT 'reservations' AS table_name, COUNT(*) AS row_count FROM reservations
UNION ALL SELECT 'reservation_rooms',    COUNT(*) FROM reservation_rooms
UNION ALL SELECT 'services',             COUNT(*) FROM services
UNION ALL SELECT 'guests',               COUNT(*) FROM guests;
