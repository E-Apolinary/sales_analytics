WITH fact AS (
    SELECT * FROM {{ ref('gold_fact_sales') }}
)
SELECT
    product_key,
    product_name,
    category,
    department,
    SUM(quantity)       AS total_units,
    SUM(gross_amount)   AS total_revenue
FROM fact
GROUP BY product_key, product_name, category, department
ORDER BY total_revenue DESC