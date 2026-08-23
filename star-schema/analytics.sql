-- Trip volume and basic KPIs
SELECT COUNT(*) AS total_trips,
       ROUND(AVG(trip_distance), 2) AS average_distance,
       ROUND(AVG(fare_amount), 2) AS average_fare
FROM fact_taxi_trip;

-- Average trip distance by pickup weekday
SELECT d.weekday_name,
       COUNT(*) AS trips,
       ROUND(AVG(f.trip_distance), 2) AS average_trip_distance
FROM fact_taxi_trip f
JOIN dim_date d ON d.date_key = f.pickup_date_key
GROUP BY d.weekday_name
ORDER BY d.weekday_name;

-- Trips and revenue by pickup borough
SELECT l.borough,
       COUNT(*) AS trips,
       ROUND(SUM(f.fare_amount), 2) AS total_fare
FROM fact_taxi_trip f
JOIN dim_location l ON l.location_key = f.pickup_location_key
GROUP BY l.borough
ORDER BY trips DESC;
