WITH ret AS (
    SELECT * FROM {{ ref('gold_fact_returns') }}
)
SELECT
    return_reason,
    COUNT(*)            AS return_count,
    SUM(refund_amount)  AS total_refunded
FROM ret
GROUP BY return_reason
ORDER BY return_count DESC