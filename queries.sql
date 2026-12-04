-- 1. Daily Schedule View
SELECT 
    a.appointment_id,
    a.start_time,
    a.end_time,
    s.first_name || ' ' || s.last_name AS staff_member,
    c.first_name || ' ' || c.last_name AS client_name,
    srv.name AS service,
    a.status
FROM appointments a
JOIN staff s ON a.staff_id = s.staff_id
JOIN clients c ON a.client_id = c.client_id
JOIN services srv ON a.service_id = srv.service_id
WHERE DATE(a.start_time) = '2026-12-05'
ORDER BY a.start_time ASC;

-- 2. Total Revenue by Service (Completed Appointments Only)
SELECT 
    srv.name AS service_name,
    COUNT(a.appointment_id) AS completed_bookings,
    SUM(srv.price) AS total_revenue
FROM services srv
LEFT JOIN appointments a 
    ON srv.service_id = a.service_id AND a.status = 'completed'
GROUP BY srv.service_id, srv.name
ORDER BY total_revenue DESC NULLS LAST;

-- 3. Staff Menu: Qualified Services per Active Staff Member
SELECT 
    s.first_name || ' ' || s.last_name AS staff_member,
    s.role,
    STRING_AGG(srv.name, ', ' ORDER BY srv.name) AS qualified_services
FROM staff s
JOIN staff_services ss ON s.staff_id = ss.staff_id
JOIN services srv ON ss.service_id = srv.service_id
WHERE s.is_active = TRUE
GROUP BY s.staff_id, s.first_name, s.last_name, s.role;

-- 4. Client Booking History & Total Spend
SELECT 
    c.first_name || ' ' || c.last_name AS client_name,
    c.email,
    COUNT(a.appointment_id) AS total_appointments,
    COALESCE(SUM(CASE WHEN a.status = 'completed' THEN srv.price ELSE 0 END), 0) AS total_spent
FROM clients c
LEFT JOIN appointments a ON c.client_id = a.client_id
LEFT JOIN services srv ON a.service_id = srv.service_id
GROUP BY c.client_id, c.first_name, c.last_name, c.email
ORDER BY total_spent DESC;

-- 5. TEST DOUBLE-BOOKING PREVENTION (Expected Result: ERROR)
INSERT INTO appointments (client_id, staff_id, service_id, start_time, end_time, status)
VALUES (3, 2, 1, '2026-12-05 15:15:00+00', '2026-12-05 15:45:00+00', 'scheduled');

-- 6. TEST INVALID TIME RANGE (Expected Result: ERROR)
INSERT INTO appointments (client_id, staff_id, service_id, start_time, end_time, status)
VALUES (3, 1, 1, '2026-12-07 12:00:00+00', '2026-12-07 11:30:00+00', 'scheduled');
