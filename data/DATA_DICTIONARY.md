# Data Dictionary

## retail_sales.csv
| Column | Meaning |
|---|---|
| order_id | Unique order-line identifier |
| order_date | Date of order |
| customer_id | Customer key |
| product_id | Product key |
| product_name | Product label |
| category / sub_category | Product classification |
| city / region | Customer location grouping |
| customer_segment | Consumer, Corporate or Small Business |
| quantity | Units purchased |
| unit_price | Selling price per unit before discount |
| discount | Discount rate (0 to 0.20) |
| sales | Net sales after discount |
| cost | Total cost for the order line |
| profit | Sales minus cost |
| payment_method | Payment type |

## customers.csv
Customer key, display name, city, region and segment.

## products.csv
Product key, product name, category and sub-category.
