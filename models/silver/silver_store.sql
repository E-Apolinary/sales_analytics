WITH source AS (
    SELECT * FROM {{ ref('bronze_store') }}
),

cleaned AS (
    SELECT
        store_sk                    AS store_key,
        UPPER(TRIM(store_code))     AS store_code,
        INITCAP(TRIM(store_name))   AS store_name,
        INITCAP(TRIM(city))         AS city,
        TRIM(state_province)        AS state_province,
        TRIM(region)                AS region,
        TRIM(country)               AS country,
        CAST(open_date AS DATE)     AS open_date,
        CAST(sq_ft AS BIGINT)       AS square_feet
    FROM source
)

SELECT * FROM cleaned