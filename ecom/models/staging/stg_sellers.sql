with base as(
    SELECT * from {{source('olist_raw','olist_sellers_dataset')}}
    )

select 
    seller_id,
    seller_zip_code_prefix as zip_code,
    seller_city as city,
    seller_state as state
from base