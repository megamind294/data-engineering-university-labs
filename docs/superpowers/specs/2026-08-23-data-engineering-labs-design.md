# Data Engineering University Labs Design

## Goal
Present database, dimensional-modelling, SQL, and Microsoft Fabric Lakehouse coursework as a reproducible portfolio repository without fabricating unrecovered screenshots, grades, or cloud resources.

## Provenance
Recovered coursework notes indicate work with SQL/data modelling and a Microsoft Fabric Lakehouse ingestion exercise using NYC Taxi Trips Parquet data, an `Ingest Data` pipeline, and a `taxi_rides` destination. Exact exported Fabric artifacts and screenshots were not recoverable, so the repository documents the workflow and provides local reproducible equivalents rather than pretending cloud exports are original files.

## Repository Contents
- `fabric-lakehouse/README.md`: step-by-step lab notes for Lakehouse + pipeline ingestion.
- `fabric-lakehouse/queries.sql`: representative analytical SQL, including pickup-weekday average trip distance and top-100 exploration.
- `star-schema/schema.sql`: a small dimensional model with date, location, and taxi-trip fact tables.
- `star-schema/sample_data.sql`: fictional/synthetic sample records only.
- `star-schema/analytics.sql`: KPI and dimensional queries.
- `tests/test_sql.py`: loads the schema/sample data into SQLite and verifies representative analytics.
- root README explains coursework context and reconstruction boundaries.

## Data Model
- `dim_date(date_key, full_date, year, month, day, weekday_name)`
- `dim_location(location_key, zone_name, borough)`
- `fact_taxi_trip(trip_id, pickup_date_key, pickup_location_key, dropoff_location_key, trip_distance, fare_amount, passenger_count)`

## Quality Rules
- No real credentials, Fabric workspace IDs, or private university identifiers.
- No claim that local SQLite DDL is a byte-for-byte export from Microsoft Fabric.
- SQL remains portable and educational.
- Synthetic sample data is clearly labeled.
- CI runs SQL tests on Python 3.11 using only the standard library.

## Success Criteria
The repository teaches the ingestion flow, demonstrates star-schema concepts, runs representative queries locally, passes CI, and accurately states what is recovered versus reconstructed.
