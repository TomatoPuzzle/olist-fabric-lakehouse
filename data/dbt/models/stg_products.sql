{{ config(materialized='table') }}

SELECT
    CAST(p.product_id AS varchar(32)) AS product_id,
    CAST(COALESCE(t.product_category_name_english,
                  p.product_category_name,
                  'unknown') AS varchar(60)) AS category
FROM {{ source('bronze', 'bronze_products') }} AS p
LEFT JOIN {{ source('bronze', 'bronze_product_category_name_translation') }} AS t
    ON p.product_category_name = t.product_category_name
