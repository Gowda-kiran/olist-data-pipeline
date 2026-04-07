{{ config(materialized='table') }}

WITH order_items AS (
    SELECT * FROM {{ ref('stg_order_items') }}
),
orders AS (
    SELECT * FROM {{ ref('stg_orders') }}
),
customers AS (
    SELECT * FROM {{ ref('dim_customer') }}
),
products AS (
    SELECT * FROM {{ ref('dim_product') }}
),
sellers AS (
    SELECT * FROM {{ ref('dim_seller') }}
),
payments AS (
    SELECT * FROM {{ ref('stg_order_payments') }}
),
reviews AS (
    SELECT * FROM {{ ref('stg_order_reviews') }}
),
dim_date AS(
    select * from {{ ref('dim_date') }}
)
SELECT
    -- Surrogate key
    {{ dbt_utils.generate_surrogate_key(['oi.order_id', 'oi.order_item_id']) }} as order_item_key,

    -- Foreign keys
    c.customer_key,
    p.product_key,
    s.seller_key,
    d.date_key,

    -- Degenerate dimensions
    oi.order_id,
    oi.order_item_id,
    o.order_status,
    pay.payment_type,

    -- Measures
    oi.price,
    oi.freight_value,
    oi.price + oi.freight_value AS total_amount,
    pay.payment_value,
    pay.payment_installments,
    rev.review_score,

    -- Dates
    o.order_purchase_date,
    o.delivery_date,
    o.estimated_delivery_date,
    oi.shipping_limit_date,

    -- Delivery metrics
    DATEDIFF('day', o.order_purchase_date, o.delivery_date) as delivery_days,
    DATEDIFF('day', o.order_purchase_date, o.estimated_delivery_date) as estimated_days

FROM order_items oi
JOIN orders o ON o.order_id = oi.order_id
JOIN customers c ON c.customer_id = o.customer_id
JOIN products p ON p.product_id = oi.product_id
JOIN sellers s ON s.seller_id = oi.seller_id
JOIN dim_date d ON d.full_date = o.order_purchase_date::DATE
LEFT JOIN payments pay ON pay.order_id = oi.order_id
LEFT JOIN reviews rev ON rev.order_id = oi.order_id