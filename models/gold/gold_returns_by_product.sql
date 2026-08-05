WITH ret AS (
    SELECT * FROM {{ ref('gold_fact_returns') }}
)
SELECT
    product_key,
    product_name,
    category,
    COUNT(*)                    AS return_count,
    SUM(returned_quantity)      AS total_units_returned,
    SUM(refund_amount)          AS total_refunded
FROM ret
GROUP BY product_key, product_name, category
ORDER BY return_count DESC