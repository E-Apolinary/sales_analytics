WITH source AS (
    SELECT * FROM {{ ref('bronze_date') }}
),

cleaned AS (
    SELECT
        date_sk                     AS date_key,
        CAST(date AS DATE)          AS date_day,
        CAST(day AS INT)            AS day_of_month,
        CAST(month AS INT)          AS month_number,
        TRIM(month_name)            AS month_name,
        CAST(quarter AS INT)        AS quarter_number,
        CAST(year AS INT)           AS year_number,
        CAST(day_of_week AS INT)    AS day_of_week,
        TRIM(day_name)              AS day_name,
        CAST(is_weekend AS BOOLEAN)       AS is_weekend,
        CAST(is_month_end AS BOOLEAN)     AS is_month_end,
        CAST(is_month_start AS BOOLEAN)   AS is_month_start,
        CAST(is_quarter_end AS BOOLEAN)   AS is_quarter_end,
        CAST(is_quarter_start AS BOOLEAN) AS is_quarter_start,
        CONCAT(CAST(year AS STRING), '-Q', CAST(quarter AS STRING)) AS year_quarter
    FROM source
)

SELECT * FROM cleaned