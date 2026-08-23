# Data Engineering University Labs

A portfolio of database, dimensional-modelling, SQL, and Microsoft Fabric Lakehouse exercises reconstructed from university lab notes.

> **Provenance:** the Microsoft Fabric workspace/export and screenshots were not recoverable. This repository documents the recovered lab flow and adds a new local SQLite companion so the modelling and analytics concepts can be reproduced. It does not claim the local SQL files are original Fabric exports.

## What is included

### Microsoft Fabric Lakehouse lab

`fabric-lakehouse/` documents a recovered ingestion exercise using:

- Microsoft Fabric Lakehouse
- a pipeline named `Ingest Data`
- NYC Taxi Trips Parquet data
- destination table `taxi_rides`
- no partitioning for the lab
- SQL exploration including a top-100 preview and average trip distance by pickup weekday

### Star-schema companion

`star-schema/` demonstrates dimensional modelling locally with:

- `dim_date`
- `dim_location`
- `fact_taxi_trip`
- synthetic sample records
- KPI, weekday, and borough aggregations

The sample dataset is intentionally fictional and exists only to make the SQL executable without publishing private or licensed course data.

## Run the local validation

No third-party Python packages are required.

```bash
python -m unittest discover -s tests -v
```

The test suite creates an in-memory SQLite database, applies the schema and synthetic data, and verifies representative fact/dimension joins and analytics.

## Repository structure

```text
fabric-lakehouse/
  README.md        recovered Fabric workflow notes
  queries.sql      representative Fabric SQL
star-schema/
  schema.sql       reconstructed dimensional model
  sample_data.sql  synthetic test records
  analytics.sql    local analytical queries
tests/
  test_sql.py      SQLite reproducibility tests
```

## Skills demonstrated

- Data ingestion concepts
- Lakehouse workflow understanding
- SQL analytics
- Fact and dimension modelling
- Star schemas
- Data validation
- Reproducible local testing
- Clear separation between recovered coursework and newly reconstructed portfolio material
