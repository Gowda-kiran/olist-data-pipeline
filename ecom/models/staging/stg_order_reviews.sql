with base as(
    SELECT * from {{source('olist_raw','olist_order_reviews_dataset')}}
    )

select 
    review_id,
    order_id,
    review_score,
    review_comment_title as title,
    review_comment_message as message,
    review_creation_date as created_at,
    review_answer_timestamp as replied_at
from base