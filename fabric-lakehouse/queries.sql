-- Representative Microsoft Fabric SQL exploration from the recovered lab notes.
-- Exact source column names can vary by NYC Taxi dataset version.

-- Preview rows after the pipeline has loaded the Lakehouse table.
SELECT TOP 100 *
FROM taxi_rides;

-- Average trip distance by pickup weekday.
-- Adapt the timestamp column name if the supplied dataset uses a different field.
SELECT
    DATENAME(WEEKDAY, tpep_pickup_datetime) AS pickup_weekday,
    AVG(trip_distance) AS average_trip_distance
FROM taxi_rides
GROUP BY DATENAME(WEEKDAY, tpep_pickup_datetime)
ORDER BY average_trip_distance DESC;
