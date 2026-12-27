{{ config(materialized='table', schema='gold') }}

SELECT product_id, category
FROM {{ ref('stg_products') }}
