{{ config(materialized='table') }}

SELECT
    CAST(customer_id AS varchar(32))        AS customer_id,
    CAST(customer_unique_id AS varchar(32)) AS customer_unique_id,
    CAST(customer_city AS varchar(60))      AS city,
    CAST(customer_state AS varchar(2))      AS state_code
FROM {{ source('bronze', 'bronze_customers') }}
