-- =====================================================================
-- Hotel Management System  |  Databases & Big Data assessment
-- File    : 02_sample_data.sql
-- Purpose : Inserts synthetic (fictional) sample data
-- Notes   : * All people, e-mail addresses (example.com) and phone numbers
--             are fictional.
--           * Money values are in USD.
--           * Data represents the hotel's year 2026; the "current date" used
--             in the demonstration queries is 2026-12-18.
--           * Room rates vary by season (Jan/Feb/Nov -10%, Jul/Aug +15%,
--             from 20 Dec +20%); the rate is stored per booking.
--           * Deposit = 30% of room charges, paid on the booking date; the
--             balance is paid at check-out for completed stays.
-- =====================================================================

-- departments
INSERT INTO departments (department_id, department_name) VALUES
  (1, 'Front Desk'),
  (2, 'Housekeeping'),
  (3, 'Food & Beverage'),
  (4, 'Maintenance'),
  (5, 'Management');

-- staff
INSERT INTO staff (staff_id, first_name, last_name, job_title, email, phone, hire_date, monthly_salary, department_id, supervisor_id) VALUES
  (1, 'Margaret', 'Collins', 'General Manager', 'margaret.collins@grandharbour-hotel.example', '+44 20 7946 0101', '2018-03-01', 6500, 5, NULL),
  (2, 'Daniel', 'Okafor', 'Front Office Manager', 'daniel.okafor@grandharbour-hotel.example', '+44 20 7946 0102', '2019-06-15', 4200, 1, 1),
  (3, 'Priya', 'Nair', 'Receptionist', 'priya.nair@grandharbour-hotel.example', '+44 20 7946 0103', '2021-02-10', 2600, 1, 2),
  (4, 'Lucas', 'Meyer', 'Receptionist', 'lucas.meyer@grandharbour-hotel.example', '+44 20 7946 0104', '2022-04-04', 2550, 1, 2),
  (5, 'Sofia', 'Rossi', 'Reservations Agent', 'sofia.rossi@grandharbour-hotel.example', '+44 20 7946 0105', '2022-09-19', 2700, 1, 2),
  (6, 'Hannah', 'Brooks', 'Head Housekeeper', 'hannah.brooks@grandharbour-hotel.example', '+44 20 7946 0106', '2019-01-21', 3300, 2, 1),
  (7, 'Tariq', 'Aziz', 'Housekeeper', 'tariq.aziz@grandharbour-hotel.example', '+44 20 7946 0107', '2023-05-08', 2100, 2, 6),
  (8, 'Elena', 'Petrova', 'Housekeeper', 'elena.petrova@grandharbour-hotel.example', '+44 20 7946 0108', '2023-07-17', 2100, 2, 6),
  (9, 'Marco', 'Bianchi', 'Executive Chef', 'marco.bianchi@grandharbour-hotel.example', '+44 20 7946 0109', '2018-10-01', 4800, 3, 1),
  (10, 'Grace', 'Mwangi', 'Restaurant Supervisor', 'grace.mwangi@grandharbour-hotel.example', '+44 20 7946 0110', '2020-08-24', 2900, 3, 9),
  (11, 'Jonathan', 'Reyes', 'Maintenance Engineer', 'jonathan.reyes@grandharbour-hotel.example', '+44 20 7946 0111', '2019-11-11', 3100, 4, 1),
  (12, 'Yusuf', 'Demir', 'Maintenance Technician', 'yusuf.demir@grandharbour-hotel.example', '+44 20 7946 0112', '2024-01-15', 2400, 4, 11);

-- guests
INSERT INTO guests (guest_id, first_name, last_name, email, phone, country, date_registered) VALUES
  (1, 'Amelia', 'Hartley', 'amelia.hartley@example.com', '+44 7700 900101', 'United Kingdom', '2025-11-02'),
  (2, 'Omar', 'Haddad', 'omar.haddad@example.com', '+962 79 555 0102', 'Jordan', '2025-12-14'),
  (3, 'Chloe', 'Laurent', 'chloe.laurent@example.com', '+33 6 55 55 01 03', 'France', '2026-01-30'),
  (4, 'Henrik', 'Johansson', 'henrik.johansson@example.com', '+46 70 555 01 04', 'Sweden', '2026-02-25'),
  (5, 'Aisha', 'Khan', 'aisha.khan@example.com', '+971 50 555 0105', 'United Arab Emirates', '2026-03-18'),
  (6, 'Lucas', 'Fernandez', 'lucas.fernandez@example.com', '+34 600 55 01 06', 'Spain', '2026-04-12'),
  (7, 'Mei Lin', 'Chen', 'meilin.chen@example.com', '+65 8555 0107', 'Singapore', '2026-05-27'),
  (8, 'Thomas', 'O''Connor', 'thomas.oconnor@example.com', '+353 85 555 0108', 'Ireland', '2026-06-03'),
  (9, 'Fatima', 'Al-Mansouri', 'fatima.almansouri@example.com', '+971 55 555 0109', 'United Arab Emirates', '2026-06-22'),
  (10, 'Rajesh', 'Patel', 'rajesh.patel@example.com', '+91 98765 55010', 'India', '2026-06-29'),
  (11, 'Sarah', 'Mitchell', 'sarah.mitchell@example.com', '+1 416 555 0111', 'Canada', '2026-07-18'),
  (12, 'Giovanni', 'Ricci', 'giovanni.ricci@example.com', '+39 340 555 0112', 'Italy', '2026-08-08'),
  (13, 'Emma', 'Schneider', 'emma.schneider@example.com', '+49 151 5550 0113', 'Germany', '2026-08-30'),
  (14, 'Kwame', 'Mensah', 'kwame.mensah@example.com', '+233 24 555 0114', 'Ghana', '2026-09-18'),
  (15, 'Isabella', 'Costa', 'isabella.costa@example.com', '+55 11 95555 0115', 'Brazil', '2026-10-08'),
  (16, 'Yuki', 'Tanaka', 'yuki.tanaka@example.com', '+81 90 5550 0116', 'Japan', '2026-11-03'),
  (17, 'Daniel', 'Novak', 'daniel.novak@example.com', '+420 605 550 117', 'Czech Republic', '2026-11-23'),
  (18, 'Olivia', 'Brown', 'olivia.brown@example.com', '+61 412 555 018', 'Australia', '2026-08-13'),
  (19, 'Mohammed', 'Yusuf', 'mohammed.yusuf@example.com', '+254 712 555 019', 'Kenya', '2026-11-26'),
  (20, 'Anna', 'Kowalska', 'anna.kowalska@example.com', '+48 600 555 020', 'Poland', '2026-11-30'),
  (21, 'James', 'Walker', 'james.walker@example.com', '+1 212 555 0121', 'United States', '2026-12-08'),
  (22, 'Linnea', 'Berg', 'linnea.berg@example.com', '+47 912 55 022', 'Norway', '2026-12-10'),
  (23, 'Carlos', 'Mendoza', 'carlos.mendoza@example.com', '+52 55 5550 0123', 'Mexico', '2026-12-12'),
  (24, 'Hye-jin', 'Park', 'hyejin.park@example.com', '+82 10 5550 0124', 'South Korea', '2026-12-15');

-- room_types
INSERT INTO room_types (room_type_id, type_name, description, base_price, max_occupancy) VALUES
  (1, 'Standard Single', 'Single bed, work desk, private bathroom', 85.00, 1),
  (2, 'Standard Double', 'Double bed, city view, private bathroom', 120.00, 2),
  (3, 'Deluxe Double', 'Large double bed, seating area, balcony', 165.00, 3),
  (4, 'Family Suite', 'Two bedrooms, living area, kitchenette', 230.00, 5),
  (5, 'Executive Suite', 'Panoramic view, lounge, separate bedroom', 340.00, 4);

-- rooms
INSERT INTO rooms (room_id, room_number, floor, room_type_id, status) VALUES
  (1, '101', 1, 1, 'Available'),
  (2, '102', 1, 1, 'Available'),
  (3, '103', 1, 2, 'Occupied'),
  (4, '104', 1, 2, 'Available'),
  (5, '105', 1, 2, 'Available'),
  (6, '201', 2, 2, 'Occupied'),
  (7, '202', 2, 2, 'Cleaning'),
  (8, '203', 2, 3, 'Available'),
  (9, '204', 2, 3, 'Available'),
  (10, '205', 2, 3, 'Available'),
  (11, '301', 3, 3, 'Available'),
  (12, '302', 3, 3, 'Available'),
  (13, '303', 3, 3, 'Available'),
  (14, '304', 3, 4, 'Maintenance'),
  (15, '305', 3, 4, 'Available'),
  (16, '401', 4, 4, 'Available'),
  (17, '402', 4, 4, 'Available'),
  (18, '403', 4, 5, 'Occupied'),
  (19, '404', 4, 5, 'Available'),
  (20, '405', 4, 5, 'Available');

-- services
INSERT INTO services (service_id, service_name, category, unit_price) VALUES
  (1, 'Breakfast Buffet', 'Food & Beverage', 18.00),
  (2, 'Dinner Set Menu', 'Food & Beverage', 42.00),
  (3, 'Room Service Meal', 'Food & Beverage', 28.00),
  (4, 'Laundry Service', 'Housekeeping', 15.00),
  (5, 'Spa Massage', 'Wellness', 75.00),
  (6, 'Airport Transfer', 'Transport', 45.00),
  (7, 'Minibar Items', 'Food & Beverage', 12.00),
  (8, 'Late Check-Out', 'Housekeeping', 40.00),
  (9, 'Extra Bed', 'Housekeeping', 25.00),
  (10, 'Pet Fee', 'Housekeeping', 30.00),
  (11, 'Conference Room Hire', 'Business', 200.00);

-- reservations
INSERT INTO reservations (reservation_id, guest_id, staff_id, booking_date, check_in_date, check_out_date, num_guests, status, special_requests) VALUES
  (1, 1, 3, '2026-01-05', '2026-01-12', '2026-01-15', 2, 'Checked-Out', 'Quiet room away from lift'),
  (2, 2, 4, '2026-01-20', '2026-02-03', '2026-02-06', 1, 'Checked-Out', NULL),
  (3, 3, 5, '2026-02-10', '2026-02-20', '2026-02-24', 4, 'Checked-Out', 'Travel cot for toddler'),
  (4, 4, 3, '2026-03-01', '2026-03-14', '2026-03-17', 2, 'Checked-Out', 'Anniversary - flowers in room'),
  (5, 5, 4, '2026-03-20', '2026-04-02', '2026-04-06', 2, 'Checked-Out', NULL),
  (6, 6, 5, '2026-04-15', '2026-05-01', '2026-05-04', 1, 'Checked-Out', NULL),
  (7, 1, 3, '2026-05-02', '2026-05-22', '2026-05-25', 2, 'Checked-Out', 'High floor'),
  (8, 7, 5, '2026-05-30', '2026-06-10', '2026-06-14', 3, 'Checked-Out', NULL),
  (9, 8, 4, '2026-06-05', '2026-06-18', '2026-06-21', 2, 'Checked-Out', NULL),
  (10, 9, 3, '2026-06-25', '2026-07-05', '2026-07-12', 5, 'Checked-Out', 'Late arrival after 22:00'),
  (11, 10, 5, '2026-07-01', '2026-07-14', '2026-07-17', 2, 'Checked-Out', NULL),
  (12, 11, 4, '2026-07-20', '2026-08-02', '2026-08-09', 4, 'Checked-Out', 'Adjoining rooms; travelling with a dog'),
  (13, 12, 3, '2026-08-10', '2026-08-20', '2026-08-23', 2, 'Checked-Out', NULL),
  (14, 2, 4, '2026-08-25', '2026-09-04', '2026-09-06', 1, 'Checked-Out', NULL),
  (15, 13, 5, '2026-09-01', '2026-09-12', '2026-09-16', 2, 'Checked-Out', NULL),
  (16, 14, 3, '2026-09-20', '2026-10-03', '2026-10-07', 2, 'Checked-Out', 'Honeymoon'),
  (17, 15, 4, '2026-10-10', '2026-10-24', '2026-10-27', 1, 'Checked-Out', NULL),
  (18, 3, 5, '2026-10-30', '2026-11-13', '2026-11-16', 4, 'Checked-Out', NULL),
  (19, 16, 3, '2026-11-05', '2026-11-20', '2026-11-23', 2, 'Checked-Out', NULL),
  (20, 17, 4, '2026-11-25', '2026-12-05', '2026-12-08', 2, 'Checked-Out', NULL),
  (21, 18, 3, '2026-08-15', '2026-09-18', '2026-09-21', 2, 'Cancelled', NULL),
  (22, 19, 5, '2026-11-28', '2026-12-10', '2026-12-13', 3, 'Cancelled', 'Cancelled by guest - flight changed'),
  (23, 20, 5, '2026-12-01', '2026-12-15', '2026-12-20', 2, 'Checked-In', NULL),
  (24, 21, 3, '2026-12-10', '2026-12-16', '2026-12-19', 1, 'Checked-In', 'Business trip - invoice required'),
  (25, 5, 4, '2026-11-30', '2026-12-17', '2026-12-22', 2, 'Checked-In', NULL),
  (26, 6, 5, '2026-12-05', '2026-12-18', '2026-12-24', 4, 'Confirmed', 'Christmas decorations if possible'),
  (27, 22, 3, '2026-12-12', '2026-12-23', '2026-12-28', 2, 'Confirmed', NULL),
  (28, 7, 4, '2026-12-14', '2026-12-30', '2027-01-03', 3, 'Confirmed', 'New Year''s Eve dinner booking'),
  (29, 9, 5, '2026-12-16', '2026-12-26', '2026-12-29', 2, 'Confirmed', NULL);

-- reservation_rooms
INSERT INTO reservation_rooms (reservation_id, room_id, nightly_rate) VALUES
  (1, 8, 148.50),
  (2, 1, 76.50),
  (3, 15, 207.00),
  (4, 9, 165.00),
  (5, 18, 340.00),
  (6, 2, 85.00),
  (7, 10, 165.00),
  (8, 11, 165.00),
  (9, 3, 120.00),
  (10, 16, 264.50),
  (11, 13, 189.75),
  (12, 14, 264.50),
  (12, 15, 264.50),
  (13, 19, 391.00),
  (14, 1, 85.00),
  (15, 4, 120.00),
  (16, 20, 340.00),
  (17, 6, 120.00),
  (18, 16, 207.00),
  (19, 12, 148.50),
  (20, 7, 120.00),
  (21, 8, 165.00),
  (22, 11, 165.00),
  (23, 18, 340.00),
  (24, 3, 120.00),
  (25, 6, 120.00),
  (26, 16, 230.00),
  (27, 9, 198.00),
  (28, 13, 198.00),
  (29, 20, 408.00);

-- reservation_services
INSERT INTO reservation_services (reservation_service_id, reservation_id, service_id, service_date, quantity, unit_price_charged) VALUES
  (1, 1, 1, '2026-01-13', 2, 18.00),
  (2, 1, 2, '2026-01-13', 2, 42.00),
  (3, 2, 4, '2026-02-04', 1, 15.00),
  (4, 3, 1, '2026-02-21', 4, 18.00),
  (5, 3, 9, '2026-02-20', 1, 25.00),
  (6, 4, 5, '2026-03-15', 2, 75.00),
  (7, 5, 1, '2026-04-03', 2, 18.00),
  (8, 5, 6, '2026-04-02', 1, 45.00),
  (9, 5, 6, '2026-04-06', 1, 45.00),
  (10, 6, 3, '2026-05-02', 2, 28.00),
  (11, 7, 2, '2026-05-23', 2, 42.00),
  (12, 7, 5, '2026-05-24', 1, 75.00),
  (13, 8, 1, '2026-06-11', 3, 18.00),
  (14, 8, 4, '2026-06-12', 1, 15.00),
  (15, 9, 7, '2026-06-19', 3, 12.00),
  (16, 10, 1, '2026-07-06', 5, 18.00),
  (17, 10, 2, '2026-07-08', 5, 42.00),
  (18, 10, 6, '2026-07-05', 1, 45.00),
  (19, 10, 9, '2026-07-05', 1, 25.00),
  (20, 11, 5, '2026-07-15', 2, 75.00),
  (21, 11, 2, '2026-07-16', 2, 42.00),
  (22, 12, 1, '2026-08-03', 4, 18.00),
  (23, 12, 1, '2026-08-04', 4, 18.00),
  (24, 12, 6, '2026-08-02', 1, 45.00),
  (25, 12, 10, '2026-08-05', 1, 30.00),
  (26, 13, 2, '2026-08-21', 2, 42.00),
  (27, 13, 5, '2026-08-22', 2, 75.00),
  (28, 14, 1, '2026-09-05', 1, 18.00),
  (29, 15, 1, '2026-09-13', 2, 18.00),
  (30, 15, 3, '2026-09-14', 1, 28.00),
  (31, 16, 2, '2026-10-04', 2, 42.00),
  (32, 16, 5, '2026-10-05', 2, 75.00),
  (33, 16, 8, '2026-10-07', 1, 40.00),
  (34, 17, 4, '2026-10-25', 1, 15.00),
  (35, 18, 1, '2026-11-14', 4, 18.00),
  (36, 18, 2, '2026-11-15', 4, 42.00),
  (37, 19, 1, '2026-11-21', 2, 18.00),
  (38, 20, 6, '2026-12-05', 1, 45.00),
  (39, 23, 1, '2026-12-16', 2, 18.00),
  (40, 23, 5, '2026-12-17', 1, 75.00),
  (41, 24, 7, '2026-12-17', 2, 12.00),
  (42, 25, 3, '2026-12-18', 1, 28.00);

-- payments
INSERT INTO payments (payment_id, reservation_id, amount, payment_date, payment_method) VALUES
  (1, 1, 133.65, '2026-01-05', 'Credit Card'),
  (2, 1, 431.85, '2026-01-15', 'Debit Card'),
  (3, 2, 68.85, '2026-01-20', 'Bank Transfer'),
  (4, 2, 175.65, '2026-02-06', 'Cash'),
  (5, 3, 248.40, '2026-02-10', 'Credit Card'),
  (6, 3, 676.60, '2026-02-24', 'Debit Card'),
  (7, 4, 645.00, '2026-03-17', 'Bank Transfer'),
  (8, 5, 408.00, '2026-03-20', 'Cash'),
  (9, 5, 1078.00, '2026-04-06', 'Credit Card'),
  (10, 6, 76.50, '2026-04-15', 'Debit Card'),
  (11, 6, 234.50, '2026-05-04', 'Bank Transfer'),
  (12, 7, 148.50, '2026-05-02', 'Cash'),
  (13, 7, 505.50, '2026-05-25', 'Credit Card'),
  (14, 8, 729.00, '2026-06-14', 'Debit Card'),
  (15, 9, 108.00, '2026-06-05', 'Bank Transfer'),
  (16, 9, 288.00, '2026-06-21', 'Cash'),
  (17, 10, 555.45, '2026-06-25', 'Credit Card'),
  (18, 10, 1666.05, '2026-07-12', 'Debit Card'),
  (19, 11, 170.78, '2026-07-01', 'Bank Transfer'),
  (20, 11, 632.47, '2026-07-17', 'Cash'),
  (21, 12, 3922.00, '2026-08-09', 'Credit Card'),
  (22, 13, 351.90, '2026-08-10', 'Debit Card'),
  (23, 13, 1055.10, '2026-08-23', 'Bank Transfer'),
  (24, 14, 51.00, '2026-08-25', 'Cash'),
  (25, 14, 137.00, '2026-09-06', 'Credit Card'),
  (26, 15, 144.00, '2026-09-01', 'Debit Card'),
  (27, 15, 400.00, '2026-09-16', 'Bank Transfer'),
  (28, 16, 1634.00, '2026-10-07', 'Cash'),
  (29, 17, 108.00, '2026-10-10', 'Credit Card'),
  (30, 17, 267.00, '2026-10-27', 'Debit Card'),
  (31, 18, 186.30, '2026-10-30', 'Bank Transfer'),
  (32, 18, 674.70, '2026-11-16', 'Cash'),
  (33, 19, 133.65, '2026-11-05', 'Credit Card'),
  (34, 19, 347.85, '2026-11-23', 'Debit Card'),
  (35, 20, 405.00, '2026-12-08', 'Bank Transfer'),
  (36, 23, 510.00, '2026-12-01', 'Cash'),
  (37, 24, 108.00, '2026-12-10', 'Credit Card'),
  (38, 25, 180.00, '2026-11-30', 'Debit Card'),
  (39, 26, 414.00, '2026-12-05', 'Bank Transfer'),
  (40, 27, 297.00, '2026-12-12', 'Cash'),
  (41, 28, 237.60, '2026-12-14', 'Credit Card'),
  (42, 29, 367.20, '2026-12-16', 'Debit Card');

-- Re-synchronise the identity counters after inserting explicit IDs,
-- so that later INSERTs without an ID continue from the next free number.
SELECT setval(pg_get_serial_sequence('departments','department_id'),          (SELECT MAX(department_id)          FROM departments));
SELECT setval(pg_get_serial_sequence('staff','staff_id'),                     (SELECT MAX(staff_id)               FROM staff));
SELECT setval(pg_get_serial_sequence('guests','guest_id'),                    (SELECT MAX(guest_id)               FROM guests));
SELECT setval(pg_get_serial_sequence('room_types','room_type_id'),            (SELECT MAX(room_type_id)           FROM room_types));
SELECT setval(pg_get_serial_sequence('rooms','room_id'),                      (SELECT MAX(room_id)                FROM rooms));
SELECT setval(pg_get_serial_sequence('services','service_id'),                (SELECT MAX(service_id)             FROM services));
SELECT setval(pg_get_serial_sequence('reservations','reservation_id'),        (SELECT MAX(reservation_id)         FROM reservations));
SELECT setval(pg_get_serial_sequence('reservation_services','reservation_service_id'), (SELECT MAX(reservation_service_id) FROM reservation_services));
SELECT setval(pg_get_serial_sequence('payments','payment_id'),                (SELECT MAX(payment_id)             FROM payments));

-- Row counts per table (quick check that all data loaded)
SELECT 'departments' AS table_name, COUNT(*) AS row_count FROM departments
UNION ALL SELECT 'staff',                COUNT(*) FROM staff
UNION ALL SELECT 'guests',               COUNT(*) FROM guests
UNION ALL SELECT 'room_types',           COUNT(*) FROM room_types
UNION ALL SELECT 'rooms',                COUNT(*) FROM rooms
UNION ALL SELECT 'services',             COUNT(*) FROM services
UNION ALL SELECT 'reservations',         COUNT(*) FROM reservations
UNION ALL SELECT 'reservation_rooms',    COUNT(*) FROM reservation_rooms
UNION ALL SELECT 'reservation_services', COUNT(*) FROM reservation_services
UNION ALL SELECT 'payments',             COUNT(*) FROM payments;
