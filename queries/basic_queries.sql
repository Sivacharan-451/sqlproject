USE sales_analysis;

-- 1. Display all customers
SELECT * FROM customers;

-- 2. Display all products
SELECT * FROM products;

-- 3. Display all orders
SELECT * FROM orders;

-- 4. Display all order items
SELECT * FROM order_items;

-- 5. Find total number of customers
SELECT COUNT(*) AS total_customers
FROM customers;

-- 6. Find total number of products
SELECT COUNT(*) AS total_products
FROM products;

-- 7. Find total number of orders
SELECT COUNT(*) AS total_orders
FROM orders;

-- 8. Find total quantity ordered
SELECT SUM(quantity) AS total_quantity
FROM order_items;

-- 9. Find average product price
SELECT AVG(price) AS average_price
FROM products;

-- 10. Find highest product price
SELECT MAX(price) AS highest_price
FROM products;

-- 11. Find lowest product price
SELECT MIN(price) AS lowest_price
FROM products;

-- 12. Display products in descending order of price
SELECT *
FROM products
ORDER BY price DESC;

-- 13. Find Electronics products
SELECT *
FROM products
WHERE category = 'Electronics';

-- 14. Find delivered orders
SELECT *
FROM orders
WHERE status = 'Delivered';

-- 15. Find products with price greater than 5000
SELECT *
FROM products
WHERE price > 5000;

-- 16. Display the top 3 expensive products
SELECT *
FROM products
ORDER BY price DESC
LIMIT 3;

-- 17. Find orders placed in January 2026
SELECT *
FROM orders
WHERE order_date BETWEEN '2026-01-01' AND '2026-01-31';

-- 18. Find customers from Hyderabad
SELECT *
FROM customers
WHERE city = 'Hyderabad';