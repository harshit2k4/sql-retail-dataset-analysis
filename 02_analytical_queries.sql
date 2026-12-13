USE retail_analytics;

-- 1. Top 2 highest-revenue product categories (completed orders only)
SELECT 
    p.category,
    SUM(oi.quantity) AS total_units_sold,
    SUM(oi.quantity * p.unit_price) AS total_revenue
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.order_status = 'Completed'
GROUP BY p.category
ORDER BY total_revenue DESC
LIMIT 2;

-- 2. Next 2 categories by revenue after skipping the #1 category
SELECT 
    p.category,
    SUM(oi.quantity * p.unit_price) AS total_revenue
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.order_status = 'Completed'
GROUP BY p.category
ORDER BY total_revenue DESC
LIMIT 2 OFFSET 1;

-- 3. Categories with total completed revenue of 2,000 or more
SELECT 
    p.category,
    SUM(oi.quantity * p.unit_price) AS total_revenue
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.order_status = 'Completed'
GROUP BY p.category
HAVING total_revenue >= 2000;

-- 4. Top 3 products by total revenue (completed orders only)
SELECT 
    p.product_name,
    p.category,
    SUM(oi.quantity * p.unit_price) AS product_revenue
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.order_status = 'Completed'
GROUP BY p.product_id, p.product_name, p.category
ORDER BY product_revenue DESC
LIMIT 3;

-- 5. Order count per customer (including customers with 0 orders)
SELECT 
    c.full_name,
    c.city,
    COUNT(o.order_id) AS total_orders
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.full_name, c.city
ORDER BY total_orders DESC;

-- 6. Total completed revenue by city
SELECT 
    c.city,
    SUM(oi.quantity * p.unit_price) AS city_revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE o.order_status = 'Completed'
GROUP BY c.city
ORDER BY city_revenue DESC;
