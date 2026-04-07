WITH base AS (
    SELECT p.*,
        t.product_category_name as category_english
    FROM {{ source('olist_raw', 'olist_products_dataset') }} p
        LEFT JOIN {{ source('olist_raw', 'product_category_name_translation') }} t ON p.product_category_name = t.product_category_name
)
SELECT product_id,
    category_english as category
FROM base