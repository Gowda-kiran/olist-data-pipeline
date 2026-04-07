WITH base AS(
select * from {{ source('olist_raw','olist_orders_dataset') }}
)
SELECT
    order_id,
    customer_id,
    order_status,
    order_purchase_timestamp::TIMESTAMP as order_purchase_date,
    order_delivered_customer_date::TIMESTAMP AS delivery_date,
    order_estimated_delivery_date::TIMESTAMP AS estimated_delivery_date
from base