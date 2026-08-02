WITH source AS (
    SELECT * FROM {{ ref('bronze_returns') }}
),

cleaned AS (
    SELECT
        TRIM(sales_id)                  AS sales_id,
        CAST(date_sk AS BIGINT)         AS date_key,
        CAST(store_sk AS BIGINT)        AS store_key,
        CAST(product_sk AS BIGINT)      AS product_key,
        CAST(returned_qty AS INT)       AS returned_quantity,
        INITCAP(TRIM(return_reason))    AS return_reason,
        CAST(refund_amount AS DECIMAL(18,2)) AS refund_amount
    FROM source
)

SELECT * FROM cleaned