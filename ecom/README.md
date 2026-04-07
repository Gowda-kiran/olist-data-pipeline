# Olist E-Commerce Data Pipeline

## Architecture
CSV Files → PostgreSQL → dlt → Snowflake RAW → dbt → Star Schema

## Stack
- **Source**: Olist Brazilian E-Commerce Dataset (Kaggle)
- **Storage**: PostgreSQL (source), Snowflake (warehouse)
- **Ingestion**: dlt (Postgres → Snowflake)
- **Transformation**: dbt Core
- **Data Model**: Kimball Star Schema

## Project Structure
ecom/
├── snowflake_setup.sql     # Warehouse, roles, privileges
├── load_olist.py           # Load CSVs to Postgres
├── load_to_snowflake.py    # dlt pipeline
└── ecom_project/           # dbt project
    └── models/
        ├── staging/        # 7 staging views
        └── marts/          # 4 dims + 1 fact table

## Data Model
Grain: One row per order item

fact_order_items
├── dim_customer
├── dim_product  
├── dim_seller
└── dim_date

## Setup
pip install dlt[snowflake] dbt-snowflake
dbt deps
dbt run
dbt test

## Results
- 99,441 customers
- 32,951 products
- 3,095 sellers
- 112,650 order items
- 11/11 dbt tests passing