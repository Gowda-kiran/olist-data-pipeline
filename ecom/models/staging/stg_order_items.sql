with base as(
    SELECT * from {{ source('olist_raw', 'olist_order_items_dataset')}}
)
select  
    order_id,
    order_item_id,
    product_id,
    seller_id,
    price,
    freight_value,
    -- Add this useful column
shipping_limit_date::TIMESTAMP as shipping_limit_date
from base