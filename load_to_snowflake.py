import dlt
from dlt.sources.sql_database import sql_database

## Source - postgres
source = sql_database(
    "postgresql://postgres:postgres@localhost:15432/postgres",
    schema="olist_raw"
)

## destination - postgres
pipeline= dlt.pipeline(
    pipeline_name="olist_pipeline",
    destination="snowflake",
    dataset_name="RAW"
)


load_info = pipeline.run(source)
print(load_info)