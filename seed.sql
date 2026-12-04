-- 1. Insert Clients
INSERT INTO clients (first_name, last_name, email, phone) VALUES
('Liam', 'Carter', 'liam.carter@example.com', '07700 900077'),
('Chloe', 'Bennett', 'chloe.bennett@example.com', '07700 900142'),
('Marcus', 'Reid', 'marcus.reid@example.com', '07700 900391'),
('Priya', 'Patel', 'priya.patel@example.com', '07700 900518'),
('Owen', 'Hughes', 'owen.hughes@example.com', '07700 900824');

-- 2. Insert Staff
INSERT INTO staff (first_name, last_name, role, is_active) VALUES
('Maya', 'Lin', 'Senior Stylist', TRUE),
('Noah', 'Brooks', 'Master Barber', TRUE),
('Elena', 'Rostova', 'Junior Stylist', TRUE),
('Sam', 'Turner', 'Barber', FALSE);

-- 3. Insert Services
INSERT INTO services (name, duration_minutes, price) VALUES
('Classic Haircut', 30, 28.00),
('Skin Fade & Beard Trim', 45, 38.00),
('Full Colour & Style', 90, 85.00),
('Express Trim', 15, 18.00);

-- 4. Assign Services to Staff (Many-to-Many)
INSERT INTO staff_services (staff_id, service_id) VALUES
(1, 1), (1, 3), (1, 4),
(2, 1), (2, 2), (2, 4),
(3, 1), (3, 4);

-- 5. Insert Appointments
INSERT INTO appointments (client_id, staff_id, service_id, start_time, end_time, status) VALUES
(1, 2, 2, '2026-12-01 10:00:00+00', '2026-12-01 10:45:00+00', 'completed'),
(2, 1, 3, '2026-12-01 11:00:00+00', '2026-12-01 12:30:00+00', 'completed'),
(3, 2, 1, '2026-12-02 14:00:00+00', '2026-12-02 14:30:00+00', 'completed'),
(4, 2, 2, '2026-12-05 15:00:00+00', '2026-12-05 15:45:00+00', 'cancelled'),
(5, 2, 1, '2026-12-05 15:00:00+00', '2026-12-05 15:30:00+00', 'scheduled'),
(1, 1, 1, '2026-12-05 16:00:00+00', '2026-12-05 16:30:00+00', 'scheduled'),
(2, 3, 4, '2026-12-06 09:30:00+00', '2026-12-06 09:45:00+00', 'scheduled');
