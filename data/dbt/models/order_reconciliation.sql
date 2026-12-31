{{ config(materialized='table', schema='gold') }}

WITH items AS (
    SELECT order_id, SUM(price + freight_value) AS order_total
    FROM {{ ref('stg_order_items') }}
    GROUP BY order_id
),
payments AS (
    SELECT order_id, SUM(payment_value) AS paid_total
    FROM {{ ref('stg_order_payments') }}
    GROUP BY order_id
)
SELECT
    o.order_id,
    o.order_status,
    i.order_total,
    p.paid_total,
    CAST(CASE
        WHEN i.order_id IS NULL THEN 'no_items'
        WHEN p.order_id IS NULL THEN 'no_payment'
        WHEN ABS(i.order_total - p.paid_total) <= 0.01 THEN 'matched'
        ELSE 'mismatch'
    END AS varchar(12)) AS reconciliation_status
FROM {{ ref('stg_orders') }} AS o
LEFT JOIN items AS i ON o.order_id = i.order_id
LEFT JOIN payments AS p ON o.order_id = p.order_id
