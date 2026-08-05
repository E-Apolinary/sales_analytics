WITH fact AS (
    SELECT * FROM {{ ref('gold_fact_sales') }}
)
SELECT
    day_name,
    is_weekend,
    COUNT(DISTINCT sales_id)   AS transaction_count,
    SUM(gross_amount)           AS total_revenue,
    ROUND(AVG(gross_amount), 2) AS avg_transaction_value
FROM fact
GROUP BY day_name, is_weekend
ORDER BY total_revenue DESC