# Olist E-Commerce Data Pipeline

End-to-end ELT pipeline built on the [Olist Brazilian E-Commerce dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce).

## Stack

| Layer | Tool | Purpose |
|-------|------|---------|
| Source | PostgreSQL 14 | Raw CSV data loaded via Python |
| Ingestion | Airbyte (abctl) | EL from Postgres → Snowflake |
| Warehouse | Snowflake | Central data warehouse |
| Transformation | dbt | Staging, intermediate, marts |

## Architecture

```
CSV Files → load_csv.py → PostgreSQL → Airbyte → Snowflake (RAW)
                                                        ↓
                                                   dbt (STAGING → MARTS)
```

## Snowflake Structure

```
OLIST/
├── RAW/        ← Airbyte lands data here
├── STAGING/    ← dbt cleans and renames
└── MARTS/      ← dbt final models for analytics
```

## Setup

### 1. Prerequisites
- Docker Desktop
- Python 3.x
- Snowflake account
- abctl (Airbyte CLI)

### 2. Install abctl
Download from https://github.com/airbytehq/abctl/releases and add to PATH.

### 3. Start Airbyte
```bash
abctl local install
```
Airbyte will be available at http://localhost:8000.
Run `abctl local credentials` to get the login password.

### 4. Set up Snowflake
Run the setup script to create the warehouse, database, schemas, and roles:
```sql
-- Run in Snowflake as ACCOUNTADMIN
snowflake_setup.sql
```

### 5. Load CSVs into Postgres
```bash
pip install -r requirements.txt
python load_csv.py
```
Update `CSV_FOLDER` and DB credentials in `load_csv.py` before running.

### 6. Configure Airbyte
- **Source**: PostgreSQL — host `localhost`, port `5432`, database `postgres`
- **Destination**: Snowflake — database `OLIST`, schema `RAW`
- Import workspace config from `.airbyte/` if available

### 7. Run dbt
```bash
cd dbt
dbt deps
dbt run
dbt test
```

## Roles

| Role | Access |
|------|--------|
| OLIST_ADMIN | Full access to all schemas |
| OLIST_DATA_ENGINEER | RAW + STAGING read/write |
| OLIST_DATA_ANALYST | MARTS read |
| OLIST_DATA_SCIENTIST | STAGING + MARTS read |
