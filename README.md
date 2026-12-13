# Retail Sales Analysis (MySQL)

A simple beginner MySQL project analyzing customer orders, products, and sales revenue.

## Tables
- **customers:** `customer_id`, `full_name`, `city`, `signup_date`
- **products:** `product_id`, `product_name`, `category`, `unit_price`
- **orders:** `order_id`, `customer_id`, `order_date`, `order_status`
- **order_items:** `order_item_id`, `order_id`, `product_id`, `quantity`

## SQL Topics Covered
- Creating tables and foreign keys
- `INNER JOIN` and `LEFT JOIN`
- `GROUP BY`, `HAVING`, `SUM()`, and `COUNT()`
- Filtering with `WHERE`, sorting with `ORDER BY`, and paginating with `LIMIT` and `OFFSET`

## How to Run
1. Run `01_schema_and_data.sql` in MySQL to create the database and sample data.
2. Run `02_analytical_queries.sql` to view the results.
