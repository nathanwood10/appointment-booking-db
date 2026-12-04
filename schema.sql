-- Enable extension required for exclusion constraints on ranges + integers
CREATE EXTENSION IF NOT EXISTS btree_gist;

-- 1. Clients Table
CREATE TABLE clients (
    client_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

-- 2. Staff Table
CREATE TABLE staff (
    staff_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    role VARCHAR(50) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE
);

-- 3. Services Table
CREATE TABLE services (
    service_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    duration_minutes INT NOT NULL CHECK (duration_minutes > 0),
    price NUMERIC(8, 2) NOT NULL CHECK (price >= 0)
);

-- 4. Many-to-Many Junction Table (Which staff can perform which service)
CREATE TABLE staff_services (
    staff_id INT REFERENCES staff(staff_id) ON DELETE CASCADE,
    service_id INT REFERENCES services(service_id) ON DELETE CASCADE,
    PRIMARY KEY (staff_id, service_id)
);

-- 5. Appointments Table
CREATE TABLE appointments (
    appointment_id SERIAL PRIMARY KEY,
    client_id INT NOT NULL REFERENCES clients(client_id) ON DELETE CASCADE,
    staff_id INT NOT NULL REFERENCES staff(staff_id) ON DELETE RESTRICT,
    service_id INT NOT NULL REFERENCES services(service_id) ON DELETE RESTRICT,
    start_time TIMESTAMPTZ NOT NULL,
    end_time TIMESTAMPTZ NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'scheduled' 
        CHECK (status IN ('scheduled', 'completed', 'cancelled')),
    
    CONSTRAINT valid_time_range CHECK (end_time > start_time),

    CONSTRAINT prevent_double_booking EXCLUDE USING gist (
        staff_id WITH =,
        tstzrange(start_time, end_time) WITH &&
    ) WHERE (status != 'cancelled')
);

-- 6. Indexes for Faster Schedule & History Lookups
CREATE INDEX idx_appointments_staff_time ON appointments(staff_id, start_time);
CREATE INDEX idx_appointments_client ON appointments(client_id);
