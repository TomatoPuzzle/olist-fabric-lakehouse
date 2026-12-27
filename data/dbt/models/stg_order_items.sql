{{ config(materialized='table') }}

SELECT
    CAST(order_id AS varchar(32))    AS order_id,
    TRY_CAST(order_item_id AS int)   AS item_number,
    CAST(product_id AS varchar(32))  AS product_id,
    CAST(seller_id AS varchar(32))   AS seller_id,
    TRY_CAST(price AS decimal(10,2))         AS price,
    TRY_CAST(freight_value AS decimal(10,2)) AS freight_value
FROM {{ source('bronze', 'bronze_order_items') }}
