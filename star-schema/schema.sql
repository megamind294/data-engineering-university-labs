PRAGMA foreign_keys = ON;

CREATE TABLE dim_date (
    date_key INTEGER PRIMARY KEY,
    full_date TEXT NOT NULL UNIQUE,
    year INTEGER NOT NULL,
    month INTEGER NOT NULL,
    day INTEGER NOT NULL,
    weekday_name TEXT NOT NULL
);

CREATE TABLE dim_location (
    location_key INTEGER PRIMARY KEY,
    zone_name TEXT NOT NULL,
    borough TEXT NOT NULL
);

CREATE TABLE fact_taxi_trip (
    trip_id INTEGER PRIMARY KEY,
    pickup_date_key INTEGER NOT NULL,
    pickup_location_key INTEGER NOT NULL,
    dropoff_location_key INTEGER NOT NULL,
    trip_distance REAL NOT NULL CHECK (trip_distance >= 0),
    fare_amount REAL NOT NULL CHECK (fare_amount >= 0),
    passenger_count INTEGER NOT NULL CHECK (passenger_count >= 0),
    FOREIGN KEY (pickup_date_key) REFERENCES dim_date(date_key),
    FOREIGN KEY (pickup_location_key) REFERENCES dim_location(location_key),
    FOREIGN KEY (dropoff_location_key) REFERENCES dim_location(location_key)
);
