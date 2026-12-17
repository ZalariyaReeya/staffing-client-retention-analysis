# Staffing & Payroll Agency — Client Retention Analysis

## Project Overview
SQL analysis for a staffing and payroll agency to measure **client churn**, **repeat purchase rate**, and **cohort retention**. Results are written in plain language for a non-technical management audience.

## Deliverables
- `staffing_retention_project.sql` — Schema, data load, and all analytical queries
- `schema_diagram.png` — Database schema (Clients, Contracts, Revenue)
- `Client_Retention_Analysis_Report.pdf` — Plain-English management report with findings & recommendations

## Database Schema
Three linked tables:
- **clients** — one row per client business (signup date, status, churn info)
- **contracts** — one row per staffing/payroll engagement (the "purchase")
- **revenue** — one row per monthly invoice (the "activity" signal)

## Metrics Analysed
1. **Cohort Retention** — grouped clients by first paid month, tracked activity Month 0–4
2. **Churn Rate & Reasons** — identified 50% churn in Feb & Apr 2024 cohorts; reasons: went in-house, price/competitor
3. **Repeat-Purchase Rate** — 3 of 10 clients (30%) are repeat buyers (Acme, Delta, Harbor)

## Tools Used
- MySQL 8.0
- draw.io (schema diagram)
- Google Docs / PDF (report)

## How to Run
```sql
CREATE DATABASE client_db;
USE client_db;
-- Run the full script:
SOURCE staffing_retention_project.sql;
