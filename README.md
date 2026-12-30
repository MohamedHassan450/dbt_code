# Job Market Data Pipeline with dbt and DuckDB

A data pipeline that uses dbt and DuckDB to transform and test job postings data, revealing top roles, locations and remote work trends.

## Overview

Job postings arrive as raw Parquet files. dbt reads them as a source with DuckDB, builds summary models and runs data tests. The goal is a repeatable pipeline that turns raw postings into answers about the data job market.

## Pipeline

```
Collect (Python) → Store (Parquet) → Transform (dbt + DuckDB) → Dashboard
```

| Stage | Status |
|---|---|
| Parquet source and dbt models | In progress |
| Python scraper | Planned |
| Dashboard | Planned |
| Daily automation (GitHub Actions) | Planned |

## Questions

- Which data roles are posted most each month?
- Which locations have the most postings?
- What share of postings allow remote work?

## Models

| Model | Description |
|---|---|
| `job_postings` | One row per job posting per scrape |
| `job_per_month` | Postings per role per month |
| `analytics_top_locations` | Total postings per location |

## Data dictionary (`job_postings`)

| Column | Description |
|---|---|
| `job_id` | Identifier of the posting |
| `job_title` | Advertised title |
| `company_name` | Hiring company |
| `job_location` | Location; `Anywhere` usually means remote |
| `job_via` | Platform the posting came through |
| `job_schedule_type` | Full-time, part-time and so on |
| `job_work_from_home` | Whether remote work is allowed |
| `search_date` | Date of the search |
| `search_term` | Keyword used to find the job |

## Project structure

```
.
├── data/raw/            # Parquet files
├── my_dbt_project/
│   ├── dbt_project.yml
│   └── models/          # SQL models and properties.yml
├── pyproject.toml
└── README.md
```

## Data quality

Tests are defined in `models/properties.yml` and run with `dbt test` or `dbt build`. They check that key columns are not empty and that each location appears once in the location summary.

## Useful commands

| Command | Purpose |
|---|---|
| `uv run dbt build` | Build and test everything |
| `uv run dbt test` | Run tests only |
| `uv run dbt run --select job_postings` | Build one model |
| `uv run dbt docs generate` | Generate documentation |
| `uv run dbt docs serve` | View documentation locally |

## Roadmap

1. Add a staging model to clean types and remove duplicates.
2. Write the Python scraper, respecting each source's terms of use.
3. Build a Streamlit dashboard.
4. Schedule daily runs with GitHub Actions.

## Setup

Requires [uv](https://docs.astral.sh/uv/).

1. Clone the repository and run `uv sync`.
2. Put the Parquet files (`raw_job_postings_*.parquet`) in `data/raw/`.
3. Add a DuckDB profile to `~/.dbt/profiles.yml`. Its name must match `profile:` in `dbt_project.yml`.
4. From the dbt project folder, run:

```bash
uv run dbt debug
uv run dbt build
```

## Tech stack

Python, uv, dbt, DuckDB, Parquet
