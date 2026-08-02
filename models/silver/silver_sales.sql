WITH source AS (
    SELECT * FROM {{ ref ('bronze_sales')}}
), 

cleaned AS (
    SELECT
        CAST(sales_id AS BIGINT)                AS sales_id,
        CAST(date_sk AS BIGINT)                 AS date_key,
        CAST(store_sk AS BIGINT)                AS store_key,
        CAST(product_sk AS BIGINT)              AS product_key,
        CAST(customer_sk AS BIGINT)             AS customer_key,
        CAST(promotion_sk AS BIGINT)            AS promotion_key,
        CAST(quantity AS INT)                   AS quantity,
        CAST(unit_price AS DECIMAL(18,2))       AS unit_price,
        CAST(gross_amount AS DECIMAL(18,2))     AS gross_amount,
        CAST(discount_amount AS DECIMAL(18,2))  AS discount_amount,
        CAST(net_amount AS DECIMAL(18,2))       AS net_amount_amount,
        TRIM(UPPER(payment_method))             AS payment_method
    FROM source
)
SELECT * FROM cleaned