{{ config(materialized='table', schema='gold') }}

WITH digits AS (
    SELECT 0 AS d UNION ALL SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3
    UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6
    UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9
),
numbers AS (
    SELECT a.d + 10 * b.d + 100 * c.d + 1000 * e.d AS n
    FROM digits a
    CROSS JOIN digits b
    CROSS JOIN digits c
    CROSS JOIN digits e
),
calendar AS (
    SELECT DATEADD(day, n, CAST('2016-01-01' AS date)) AS date_day
    FROM numbers
    WHERE n < 1096
)
SELECT
    date_day,
    YEAR(date_day)                                 AS year_number,
    MONTH(date_day)                                AS month_number,
    CAST(DATENAME(month, date_day) AS varchar(10)) AS month_name,
    CAST(CONVERT(char(7), date_day, 126) AS varchar(7)) AS year_month
FROM calendar
