WITH base AS(
    select * from {{ ref('stg_sellers') }}
)
SELECT
    {{ dbt_utils.generate_surrogate_key(['seller_id']) }} as seller_key,
    seller_id,
    zip_code,
    city,
    state
FROM base