{{ config(materialized='table', schema='gold') }}

SELECT customer_id, customer_unique_id, city, state_code
FROM {{ ref('stg_customers') }}
