WITH source AS (
    SELECT * FROM {{ ref('bronze_product') }}
),

cleaned AS (
    SELECT
        CAST(product_sk AS BIGINT)          AS product_key,
        UPPER(TRIM(product_code))           AS product_code,
        TRIM(product_name)                  AS product_name,
        TRIM(department)                    AS department,
        TRIM(category)                      AS category,
        CAST(supplier_sk AS BIGINT)         AS supplier_key,
        CAST(list_price AS DECIMAL(18,2))   AS list_price,
        LOWER(TRIM(uom))                    AS unit_of_measure
    FROM source
)

SELECT * FROM cleaned
