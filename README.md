# Appointment Booking Database (PostgreSQL)

A normalized relational database schema built with **PostgreSQL** for managing client appointments, staff qualifications, service catalogs, and schedule availability for a modern barbershop/grooming studio.

## Entity-Relationship Diagram (ERD)

![Database ERD](./erd_diagram.png)

## Key Features & Data Integrity
* **3NF Normalized Schema:** Separates `clients`, `staff`, `services`, and transactional `appointments` to eliminate data redundancy.
* **Many-to-Many Qualification Mapping:** Uses a `staff_services` junction table with a composite primary key to enforce which staff members are qualified to perform specific services.
* **Double-Booking Prevention:** Uses PostgreSQL's `btree_gist` extension and an `EXCLUDE USING gist` constraint with `tstzrange` to physically block overlapping appointments for the same staff member (while ignoring `cancelled` slots).
* **Domain & Time Validation:** Enforces positive prices and durations, valid status enums, and `CHECK (end_time > start_time)` constraints.
* **Query Optimization:** Includes composite and single-column indexes on `appointments(staff_id, start_time)` and `appointments(client_id)` for fast daily schedule and client history lookups.

## Project Structure
* `schema.sql` — Database extensions, table definitions, keys, constraints, and indexes.
* `seed.sql` — Realistic sample data for testing queries and constraints.
* `queries.sql` — Analytical business queries (revenue by service, daily schedules, client spend) and constraint validation tests.
* `erd_diagram.png` — Visual schema diagram generated via dbdiagram.io.

## How to Run Locally
1. Ensure **PostgreSQL** is installed and running locally.
2. Create a new database named `appointment_booking`:
   ```sql
   CREATE DATABASE appointment_booking;
   ```
3. Run the scripts in order inside `appointment_booking`:
   1. Execute `schema.sql` to build the tables and constraints.
   2. Execute `seed.sql` to populate sample records.
   3. Run the queries in `queries.sql` to inspect reporting outputs and verify constraint enforcement.
