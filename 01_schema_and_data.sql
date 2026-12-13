CREATE DATABASE IF NOT EXISTS retail_analytics;
USE retail_analytics;

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100),
    city VARCHAR(60),
    signup_date DATE
);

CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    unit_price DECIMAL(10, 2)
);

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    order_status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers (full_name, city, signup_date) VALUES
('Aarav Sharma', 'Bengaluru', '2025-01-12'),
('Priya Nair', 'Chennai', '2025-02-03'),
('Rohan Verma', 'Hyderabad', '2025-02-18'),
('Sneha Kulkarni', 'Pune', '2025-03-05'),
('Vikram Singh', 'Bengaluru', '2025-03-22');

INSERT INTO products (product_name, category, unit_price) VALUES
('Wireless Mouse', 'Electronics', 799.00),
('Mechanical Keyboard', 'Electronics', 2499.00),
('USB-C Hub', 'Accessories', 1299.00),
('Desk Lamp', 'Home Office', 999.00),
('Laptop Stand', 'Home Office', 1499.00);

INSERT INTO orders (customer_id, order_date, order_status) VALUES
(1, '2025-04-02', 'Completed'),
(1, '2025-04-19', 'Completed'),
(2, '2025-04-10', 'Completed'),
(3, '2025-04-15', 'Cancelled'),
(4, '2025-04-21', 'Completed');

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 2),
(1, 3, 1),
(2, 2, 1),
(3, 4, 2),
(3, 5, 1),
(4, 2, 1),
(5, 1, 1),
(5, 5, 2);
