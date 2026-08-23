import sqlite3
import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]


class DataEngineeringSqlTests(unittest.TestCase):
    def setUp(self):
        self.connection = sqlite3.connect(":memory:")
        self.connection.row_factory = sqlite3.Row
        self.connection.executescript((ROOT / "star-schema" / "schema.sql").read_text())
        self.connection.executescript((ROOT / "star-schema" / "sample_data.sql").read_text())

    def tearDown(self):
        self.connection.close()

    def test_fact_table_joins_dimensions(self):
        row = self.connection.execute(
            """
            SELECT d.weekday_name, pickup.zone_name AS pickup_zone,
                   dropoff.zone_name AS dropoff_zone, f.trip_distance
            FROM fact_taxi_trip f
            JOIN dim_date d ON d.date_key = f.pickup_date_key
            JOIN dim_location pickup ON pickup.location_key = f.pickup_location_key
            JOIN dim_location dropoff ON dropoff.location_key = f.dropoff_location_key
            WHERE f.trip_id = 1
            """
        ).fetchone()
        self.assertEqual(row["weekday_name"], "Monday")
        self.assertEqual(row["pickup_zone"], "Central Station")
        self.assertEqual(row["dropoff_zone"], "Riverside")

    def test_average_distance_by_weekday(self):
        rows = self.connection.execute(
            """
            SELECT d.weekday_name, ROUND(AVG(f.trip_distance), 2) AS avg_distance
            FROM fact_taxi_trip f
            JOIN dim_date d ON d.date_key = f.pickup_date_key
            GROUP BY d.weekday_name
            ORDER BY d.weekday_name
            """
        ).fetchall()
        values = {row["weekday_name"]: row["avg_distance"] for row in rows}
        self.assertEqual(values["Monday"], 3.1)
        self.assertEqual(values["Tuesday"], 5.2)

    def test_borough_trip_counts(self):
        rows = self.connection.execute(
            """
            SELECT l.borough, COUNT(*) AS trips
            FROM fact_taxi_trip f
            JOIN dim_location l ON l.location_key = f.pickup_location_key
            GROUP BY l.borough
            ORDER BY l.borough
            """
        ).fetchall()
        self.assertEqual(sum(row["trips"] for row in rows), 4)


if __name__ == "__main__":
    unittest.main()
