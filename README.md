Olist E-Commerce Data Pipeline
Overview

This project builds an end-to-end data pipeline using the Olist Brazilian E-Commerce dataset. It ingests raw CSV data, loads it into a data warehouse, and transforms it into a Kimball-style star schema for analytics.

Architecture
CSV Files 
   ↓
PostgreSQL (Source)
   ↓
dlt (Ingestion)
   ↓
Snowflake (RAW Layer)
   ↓
dbt (Transformation)
   ↓
Star Schema (Analytics Layer)
Tech Stack
Source: Olist Dataset (Kaggle)
Storage: PostgreSQL (source), Snowflake (warehouse)
Ingestion: dlt (Postgres to Snowflake)
Transformation: dbt Core
Data Modeling: Kimball Star Schema
Project Structure
ecom/
├── snowflake_setup.sql        # Warehouse, roles, privileges
├── load_olist.py              # Load CSVs into PostgreSQL
├── load_to_snowflake.py       # dlt ingestion pipeline
└── ecom_project/              # dbt project
    └── models/
        ├── staging/           # 7 staging models
        └── marts/             # 4 dimensions + 1 fact table
Data Model

Grain: One row per order item

Fact table:

fact_order_items

Dimension tables:

dim_customer
dim_product
dim_seller
dim_date
Setup

Install dependencies:

pip install dlt[snowflake] dbt-snowflake

Run dbt:

dbt deps
dbt run
dbt test
Results
99,441 customers
32,951 products
3,095 sellers
112,650 order items
11/11 dbt tests passing

<img width="1792" height="949" alt="image" src="https://github.com/user-attachments/assets/f049c7c0-8a1b-4127-9486-885bd626934d" />

