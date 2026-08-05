WITH ret AS (
    SELECT * FROM {{ ref('gold_fact_returns') }}
)
SELECT
    store_key,
    store_name,
    region,
    COUNT(*)            AS return_count,
    SUM(refund_amount)  AS total_refunded
FROM ret
GROUP BY store_key, store_name, region
ORDER BY return_count DESC