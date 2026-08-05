WITH fact AS (
    SELECT * FROM {{ ref('gold_fact_sales') }}
)
SELECT
    year_number,
    month_number,
    month_name,
    COUNT(DISTINCT sales_id)   AS transaction_count,
    SUM(quantity)               AS total_units,
    SUM(gross_amount)           AS total_revenue
FROM fact
GROUP BY year_number, month_number, month_name
ORDER BY year_number, month_number