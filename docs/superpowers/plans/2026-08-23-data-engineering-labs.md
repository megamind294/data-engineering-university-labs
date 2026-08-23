# Data Engineering University Labs Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build a reproducible portfolio of SQL, star-schema, and Microsoft Fabric Lakehouse coursework with local tests and accurate provenance.

**Architecture:** Documentation records the recovered Fabric ingestion workflow while local SQLite-compatible SQL recreates the dimensional-modelling concepts for repeatable testing. A Python unittest suite executes schema, synthetic seed data, and analytics without external services.

**Tech Stack:** SQL, SQLite, Python 3.11 standard library, Microsoft Fabric documentation notes, GitHub Actions.

**Spec:** `docs/superpowers/specs/2026-08-23-data-engineering-labs-design.md`

## Global Constraints
- Do not fabricate Fabric exports, screenshots, grades, IDs, or credentials.
- Local SQL is a reconstructed equivalent, not an original cloud export.
- Sample data must be synthetic.
- CI uses Python 3.11 and standard-library unittest.

---

### Task 1: Dimensional schema and tests
- Create `star-schema/schema.sql`, `star-schema/sample_data.sql`, `tests/test_sql.py`.
- Tests load SQL into an in-memory SQLite database and assert fact/dimension joins and row counts.

### Task 2: Analytics queries
- Create `star-schema/analytics.sql` and extend tests to verify total trips, average distance by weekday, and borough aggregation.

### Task 3: Fabric Lakehouse lab documentation
- Create `fabric-lakehouse/README.md` and `fabric-lakehouse/queries.sql` documenting the recovered `Ingest Data` -> `taxi_rides` workflow and representative SQL.

### Task 4: CI and portfolio README
- Create `.github/workflows/ci.yml`, `.gitignore`, and root `README.md`.
- Run `python -m unittest discover -s tests -v` in CI.
- Open PR, inspect CI, fix any failures, and squash-merge when green.

## Self-Review
The plan covers Fabric ingestion notes, dimensional modelling, SQL analytics, synthetic data, reproducible tests, CI, and provenance without unrecovered artifacts.
