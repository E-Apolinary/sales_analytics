WITH fact AS (
    SELECT * FROM {{ ref('gold_fact_sales') }}
)
SELECT
    store_key,
    store_name,
    city,
    region,
    country,
    COUNT(DISTINCT sales_id)   AS transaction_count,
    SUM(gross_amount)           AS total_revenue
FROM fact
GROUP BY store_key, store_name, city, region, country
ORDER BY total_revenue DESC