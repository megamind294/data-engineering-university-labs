-- Synthetic records created for local portfolio testing; not original NYC Taxi records.
INSERT INTO dim_date VALUES
(20260105, '2026-01-05', 2026, 1, 5, 'Monday'),
(20260106, '2026-01-06', 2026, 1, 6, 'Tuesday');

INSERT INTO dim_location VALUES
(1, 'Central Station', 'Central'),
(2, 'Riverside', 'North'),
(3, 'University', 'Central');

INSERT INTO fact_taxi_trip VALUES
(1, 20260105, 1, 2, 2.4, 16.50, 1),
(2, 20260105, 3, 1, 3.8, 21.00, 2),
(3, 20260106, 2, 3, 4.7, 24.50, 1),
(4, 20260106, 1, 3, 5.7, 30.00, 3);
