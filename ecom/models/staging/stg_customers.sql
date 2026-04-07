with base as(
    SELECT * from {{source('olist_raw','olist_customers_dataset')}}
    )

select 
    customer_id,
    customer_unique_id,
    customer_zip_code_prefix as zip_code,
    customer_city as city,
    customer_state as state
from base