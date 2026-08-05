WITH returns AS (
    SELECT * FROM {{ ref('silver_returns') }}
),
products AS ( SELECT * FROM {{ ref('silver_product') }} ),
stores   AS ( SELECT * FROM {{ ref('silver_store') }} ),
dates    AS ( SELECT * FROM {{ ref('silver_date') }} ),

final AS (
    SELECT
        r.sales_id,
        r.date_key,
        d.month_name,
        d.year_number,
        r.store_key,
        st.store_name,
        st.region,
        r.product_key,
        p.product_name,
        p.category,
        r.returned_quantity,
        r.return_reason,
        r.refund_amount
    FROM returns r
    LEFT JOIN dates    d  ON r.date_key    = d.date_key
    LEFT JOIN stores   st ON r.store_key   = st.store_key
    LEFT JOIN products p  ON r.product_key = p.product_key
)
SELECT * FROM final