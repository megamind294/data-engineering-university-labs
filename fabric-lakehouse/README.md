# Microsoft Fabric Lakehouse Ingestion Lab

This folder documents a recovered university lab workflow using **Microsoft Fabric Lakehouse**, a data pipeline, Parquet taxi-trip data, and SQL exploration.

> The original Fabric workspace/export and screenshots were not recoverable. These notes preserve the remembered lab flow without claiming that this repository contains an exported Fabric workspace.

## Recovered lab flow

1. Create or open a Microsoft Fabric workspace and Lakehouse.
2. Create a pipeline named **`Ingest Data`**.
3. Configure a source using the NYC Taxi Trips Parquet dataset supplied/referenced by the lab.
4. Use the Lakehouse as the destination.
5. Load the data into a table named **`taxi_rides`**.
6. Use no partitioning for the exercise.
7. Run the pipeline and confirm that rows appear in the Lakehouse table.
8. Explore the ingested data with SQL, including a top-100 preview and an aggregation of average trip distance by pickup weekday.

## What the exercise demonstrates

- Batch ingestion into a Lakehouse.
- Parquet as an analytical source format.
- Pipeline source/destination configuration.
- Table creation and validation after ingestion.
- SQL exploration and aggregation after loading data.
- How ingestion and analytics fit together in a simple data-engineering workflow.

## Local companion

The `../star-schema/` folder is a **new local reconstruction for portfolio purposes**. It is not a Fabric export. It provides a small dimensional model and synthetic records so the SQL/data-modelling ideas can be run and tested without requiring a Fabric subscription.
