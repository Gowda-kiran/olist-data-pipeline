with base as(
    SELECT * from {{source('olist_raw','olist_order_payments_dataset')}}
    )

select 
    order_id,
    payment_type,
    payment_value,
    payment_installments
from base