WITH sales AS (
    SELECT * FROM {{ ref('silver_sales') }}
),

products AS (
    SELECT * FROM {{ ref('silver_product') }}
),

stores AS (
    SELECT * FROM {{ ref('silver_store') }}
),

dates AS (
    SELECT * FROM {{ ref('silver_date') }}
),

customers AS (
    SELECT * FROM {{ ref('silver_customer') }}
),

final AS (
    SELECT
        s.sales_id,
        s.date_key,
        d.date_day,
        d.month_number,
        d.month_name,
        d.year_number,
        d.day_name,
        d.is_weekend,
        s.store_key,
        st.store_name,
        st.city,
        st.region,
        st.country,
        s.product_key,
        p.product_name,
        p.department,
        p.category,
        s.customer_key,
        c.first_name,
        c.last_name,
        c.loyalty_tier,
        s.quantity,
        s.gross_amount
    FROM sales s
    LEFT JOIN dates     d  ON s.date_key     = d.date_key
    LEFT JOIN stores    st ON s.store_key    = st.store_key
    LEFT JOIN products  p  ON s.product_key  = p.product_key
    LEFT JOIN customers c  ON s.customer_key = c.customer_key
)

SELECT * FROM final