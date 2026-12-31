{{ config(materialized='table') }}

SELECT
    CAST(order_id AS varchar(32))        AS order_id,
    TRY_CAST(payment_sequential AS int)  AS payment_number,
    CAST(payment_type AS varchar(20))    AS payment_type,
    TRY_CAST(payment_installments AS int)    AS installments,
    TRY_CAST(payment_value AS decimal(10,2)) AS payment_value
FROM {{ source('bronze', 'bronze_order_payments') }}
