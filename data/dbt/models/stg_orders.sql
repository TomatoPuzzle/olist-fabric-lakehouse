{{ config(materialized='table') }}

SELECT
    CAST(order_id AS varchar(32))     AS order_id,
    CAST(customer_id AS varchar(32))  AS customer_id,
    CAST(order_status AS varchar(20)) AS order_status,
    TRY_CAST(order_purchase_timestamp AS datetime2(0))      AS purchased_at,
    TRY_CAST(order_approved_at AS datetime2(0))             AS approved_at,
    TRY_CAST(order_delivered_carrier_date AS datetime2(0))  AS shipped_at,
    TRY_CAST(order_delivered_customer_date AS datetime2(0)) AS delivered_at,
    TRY_CAST(order_estimated_delivery_date AS datetime2(0)) AS estimated_delivery_at
FROM {{ source('bronze', 'bronze_orders') }}
