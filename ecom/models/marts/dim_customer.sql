with base AS(
    SELECT * from {{ ref('stg_customers') }}
)
SELECT
    {{ dbt_utils.generate_surrogate_key(['customer_id']) }} as customer_key,
    customer_id,
    customer_unique_id,
    zip_code,
    city,
    state
from base