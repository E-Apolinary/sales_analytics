WITH source AS (
    SELECT * FROM {{ ref ('bronze_customer')}}
),
   cleaned AS (
       SELECT
        CAST(customer_sk AS BIGINT)    AS customer_key,
        TRIM(customer_code)            AS customer_code,
        TRIM(INITCAP(first_name))      AS first_name,
        TRIM(INITCAP(last_name))       AS last_name,
        TRIM(gender)                   AS gender,
        TRIM(email)                    AS email,
        TRIM(phone)                    AS phone,
        TRIM(loyalty_tier)             AS loyalty_tier,
        CAST(signup_date AS DATE)      AS signup_date
    FROM source
    )

    SELECT * FROM cleaned