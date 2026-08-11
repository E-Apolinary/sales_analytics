# Sales Analytics — dbt + Databricks

An end-to-end analytics engineering project: a dimensional data warehouse
built with dbt on Databricks, following the medallion architecture
(bronze → silver → gold), fully tested, documented, and deployed on a schedule.

## Overview

This project transforms raw retail sales and returns data into
analysis-ready marts that answer key business questions:

- Revenue by month, store, and product
- Best- and worst-performing stores and products
- Return rates and most common return reasons
- Headline KPIs (revenue, transactions, refund rate, net revenue)

The gold marts feed a Tableau dashboard for visualization.

## Architecture

The project follows a three-layer medallion structure:

- **Bronze** — raw source tables registered in dbt, materialized as views
  with light 1:1 pass-through.
- **Silver** — cleaned and standardized dimensions and facts: type casting,
  trimming, renaming, deduplication.
- **Gold** — business-ready star schema. A central sales fact joined to all
  dimensions, plus purpose-built aggregated marts (sales by month/store/product,
  returns analysis, KPI summary).

Data flows: `sources → bronze → silver → gold`

## Tech stack

- **dbt** (dbt Cloud) — transformation, testing, documentation
- **Databricks** (Unity Catalog, SQL warehouse) — data platform
- **Git / GitHub** — version control with a branch → PR → merge workflow
- **Tableau** — visualization

## Data quality

The project includes data tests covering:

- `unique` and `not_null` on all dimension primary keys
- `relationships` tests on every fact foreign key (referential integrity)
- Aggregation integrity on the gold marts

All tests pass on each production build.

## Deployment

A scheduled dbt Cloud job runs `dbt build` (run + test) followed by
`dbt docs generate` against the production environment, keeping the
warehouse and documentation current.

## Project structure
models/
source/ source definitions
bronze/ raw pass-through views
silver/ cleaned dimensions and facts
gold/ fact tables and aggregated marts

## Data lineage
<img width="1809" height="897" alt="image" src="https://github.com/user-attachments/assets/65fb6941-02f6-4dbc-9200-a27f105f3c10" />

## Author

Built by Elias as a hands-on analytics engineering project.
