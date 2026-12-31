SELECT 'row count mismatch' AS problem
WHERE (SELECT COUNT(*) FROM {{ ref('fact_sales') }})
   <> (SELECT COUNT(*) FROM {{ ref('stg_order_items') }})
