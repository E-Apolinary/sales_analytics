WITH sales AS (
    SELECT product_key, product_name, category,
           SUM(quantity) AS units_sold,
           SUM(gross_amount) AS revenue
    FROM {{ ref('gold_fact_sales') }}
    GROUP BY product_key, product_name, category
),
returns AS (
    SELECT product_key,
           SUM(returned_quantity) AS units_returned,
           SUM(refund_amount) AS refunded
    FROM {{ ref('gold_fact_returns') }}
    GROUP BY product_key
)
SELECT
    s.product_key,
    s.product_name,
    s.category,
    s.units_sold,
    s.revenue,
    COALESCE(r.units_returned, 0)   AS units_returned,
    COALESCE(r.refunded, 0)         AS refunded,
    ROUND(COALESCE(r.units_returned, 0) / NULLIF(s.units_sold, 0) * 100, 2) AS return_rate_pct
FROM sales s
LEFT JOIN returns r ON s.product_key = r.product_key
ORDER BY return_rate_pct DESC