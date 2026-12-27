# Data Dictionary: Retail Semantic Model (sm_retail)

Source: Brazilian E-Commerce Public Dataset by Olist (CC BY-NC-SA 4.0). Currency: Brazilian real (R$).

## fact_sales (one row per item in an order)

| Column | Meaning |
|---|---|
| order_id | ID of the order |
| item_number | Position of the item within the order |
| customer_id | Links to dim_customer |
| product_id | Links to dim_product |
| seller_id | ID of the seller |
| order_date | Purchase date, links to dim_date |
| order_status | Stage of the order |
| price | Item price, without freight |
| freight_value | Shipping cost for the item |

## dim_customer (one row per customer record on an order)

| Column | Meaning |
|---|---|
| customer_id | Unique key for this table |
| customer_unique_id | Identifies the same person across orders |
| city | Customer city |
| state_code | Two-letter Brazilian state code |

## dim_product (one row per product)

| Column | Meaning |
|---|---|
| product_id | Unique key for this table |
| category | English category name, else Portuguese, else "unknown" |

## dim_date (one row per day, 2016 to 2018)

| Column | Meaning |
|---|---|
| date_day | Calendar date, unique key |
| year_number | Year |
| month_number | Month number, 1 to 12 |
| month_name | Month name |
| year_month | Year and month, for example 2017-03 |

## Measures (stored in key_measures)

| Measure | Definition |
|---|---|
| Total Revenue | Sum of price, excluding canceled and unavailable orders |
| Total Orders | Distinct orders with at least one item, excluding canceled and unavailable orders |
| Average Order Value | Total Revenue divided by Total Orders |

## Relationships (one to many, single direction)

| From (one) | To (many) |
|---|---|
| dim_customer.customer_id | fact_sales.customer_id |
| dim_product.product_id | fact_sales.product_id |
| dim_date.date_day | fact_sales.order_date |

## Security

| Role | Table | Rule |
|---|---|---|
| Sales_SP | dim_customer | state_code = "SP" |

The model connects with a fixed identity, so row-level security is applied to the viewer while data is read with one stored account.
