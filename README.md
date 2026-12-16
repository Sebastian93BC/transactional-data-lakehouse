# Transactional Data Lakehouse

Transactional data lakehouse built with **Dagster**, **DuckDB**, **Dask**, and **MongoDB**, running on **Docker/Kubernetes** and deployed to **GCP Cloud Storage**.

> **Status:** Phase 0 — Repository initialization and local infrastructure baseline.

---

## Overview

This repository implements an end-to-end transactional processing module on top of a hybrid lakehouse architecture:

- **Ingestion & Sources:** Synthetic transactional CSVs (e.g., `2:1` transactions-to-observations enrichment) and a MongoDB operational database.
- **Analytical Engine & Catalog:** Embedded **DuckDB** with strict memory/thread budgeting and disk spill control, paired with an automatic **DuckLake / PostgreSQL** catalog and read-only **DuckDB UI**.
- **Parallel Processing:** Incremental evaluation comparing pure **DuckDB** pipelines against a dedicated **Dask + DuckDB** code location.
- **Orchestration & Deployment:** Multi-code-location **Dagster** (`webserver`, `daemon`, gRPC `code-server`s), tested locally with **Docker** and **Kubernetes** before deploying to **GKE** and **GCP Cloud Storage (`gs://`)**.

---

## Repository Layout

```text
transactional-data-lakehouse/
├── pyproject.toml                       # Root workspace & dev tooling
├── .env.example                         # Local environment template
├── libs/
│   └── lake_comun/                      # Shared package (DuckDB, MongoDB, atomic lake I/O)
│       ├── pyproject.toml
│       └── src/lake_comun/
├── projects/
│   ├── plataforma/                      # Shared code location (raw sensor, catalog, maintenance)
│   │   ├── pyproject.toml
│   │   ├── src/plataforma/
│   │   └── tests/
│   └── modulo_duckdb/                   # Domain code location (DuckDB + Python pipeline)
│       ├── pyproject.toml
│       ├── src/modulo_duckdb/
│       └── tests/
├── scripts/                             # Synthetic data generators & DuckDB UI helper
├── deploy/
│   ├── docker/                          # Local Docker Compose (Postgres, MongoDB, Dagster)
│   ├── k8s-local/                       # Local Kubernetes manifests
│   └── gcp/                             # GKE + Cloud Storage (GCS) deployment manifests
└── docs/img/                            # Architecture diagrams (SVG)
```

---

## Roadmap

- [x] **Phase 0:** Repository layout (`src/`), `.gitignore`, and local Docker Compose for PostgreSQL + MongoDB.
- [ ] **Phase 1:** Synthetic data generator and core pipeline (`CSV / MongoDB -> DuckDB -> Parquet -> MongoDB`).
- [ ] **Phase 2:** Multi-code-location Dagster, DuckDB UI, dedicated `modulo_dask` code location, and local Kubernetes validation.
- [ ] **Phase 3:** GCP Cloud Storage (`gs://`) integration, GKE deployment, and full documentation.

---

## Quick Start (Phase 0 — Local Databases)

1. Copy the environment template:
   ```bash
   cp .env.example .env
   ```
2. Start local PostgreSQL (Dagster + DuckLake catalog) and MongoDB:
   ```bash
   docker compose -f deploy/docker/docker-compose.yml up -d
   docker compose -f deploy/docker/docker-compose.yml ps
   ```
