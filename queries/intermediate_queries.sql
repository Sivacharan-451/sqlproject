USE sales_analysis;

-- 1. Display customer names with their order IDs
SELECT
    c.customer_name,
    o.order_id
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id;

-- 2. Display product names with their order IDs
SELECT
    p.product_name,
    oi.order_id
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id;

-- 3. Display complete order details with customer names
SELECT
    o.order_id,
    c.customer_name,
    o.order_date,
    o.status
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id;

-- 4. Calculate total revenue
SELECT
    SUM(oi.quantity * p.price) AS total_revenue
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id;

-- 5. Calculate revenue from delivered orders
SELECT
    SUM(oi.quantity * p.price) AS delivered_revenue
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN products p
ON oi.product_id = p.product_id
WHERE o.status = 'Delivered';

-- 6. Find category-wise sales
SELECT
    p.category,
    SUM(oi.quantity * p.price) AS category_sales
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.category;

-- 7. Find quantity sold for each product
SELECT
    p.product_name,
    SUM(oi.quantity) AS total_quantity
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name;

-- 8. Find top 5 products based on revenue
SELECT
    p.product_name,
    SUM(oi.quantity * p.price) AS total_revenue
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC
LIMIT 5;

-- 9. Find customer-wise total orders
SELECT
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;

-- 10. Find city-wise revenue
SELECT
    c.city,
    SUM(oi.quantity * p.price) AS total_revenue
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN products p
ON oi.product_id = p.product_id
GROUP BY c.city
ORDER BY total_revenue DESC;

-- 11. Find orders grouped by status
SELECT
    status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY status;

-- 12. Find customers who placed more than one order
SELECT
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 1;

-- 13. Find products with average price greater than 5000
SELECT
    category,
    AVG(price) AS average_price
FROM products
GROUP BY category
HAVING AVG(price) > 5000;

-- 14. Calculate average order value for delivered orders
SELECT
    AVG(order_total) AS average_order_value
FROM (
    SELECT
        o.order_id,
        SUM(oi.quantity * p.price) AS order_total
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN products p ON oi.product_id = p.product_id
    WHERE o.status = 'Delivered'
    GROUP BY o.order_id
) AS order_summary;