WITH sales AS (
    SELECT
        COUNT(DISTINCT sales_id) AS total_transactions,
        SUM(gross_amount)         AS total_revenue,
        SUM(quantity)             AS total_units_sold,
        ROUND(AVG(gross_amount),2) AS avg_transaction_value,
        COUNT(DISTINCT customer_key) AS active_customers
    FROM {{ ref('gold_fact_sales') }}
),
returns AS (
    SELECT
        COUNT(*)           AS total_returns,
        SUM(refund_amount) AS total_refunded
    FROM {{ ref('gold_fact_returns') }}
)
SELECT
    s.total_revenue,
    s.total_transactions,
    s.total_units_sold,
    s.avg_transaction_value,
    s.active_customers,
    r.total_returns,
    r.total_refunded,
    ROUND(r.total_refunded / NULLIF(s.total_revenue,0) * 100, 2) AS refund_rate_pct,
    s.total_revenue - COALESCE(r.total_refunded,0) AS net_revenue
FROM sales s
CROSS JOIN returns r