{{ config(materialized='table', schema='gold') }}

SELECT
    i.order_id,
    i.item_number,
    o.customer_id,
    i.product_id,
    i.seller_id,
    CAST(o.purchased_at AS date) AS order_date,
    o.order_status,
    i.price,
    i.freight_value
FROM {{ ref('stg_order_items') }} AS i
INNER JOIN {{ ref('stg_orders') }} AS o
    ON i.order_id = o.order_id
