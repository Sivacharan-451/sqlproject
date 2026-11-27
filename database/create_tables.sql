-- CREATE TABLE customers (
--     customer_id INT PRIMARY KEY AUTO_INCREMENT,
--     customer_name VARCHAR(100),
--     email VARCHAR(100),
--     city VARCHAR(50),
--     country VARCHAR(50)
-- );



-- USE sales_analysis;

-- CREATE TABLE products (
--     product_id INT PRIMARY KEY AUTO_INCREMENT,
--     product_name VARCHAR(100) NOT NULL,
--     category VARCHAR(50),
--     price DECIMAL(10,2) NOT NULL
-- );

-- CREATE TABLE orders (
--     order_id INT PRIMARY KEY AUTO_INCREMENT,
--     customer_id INT,
--     order_date DATE,
--     status VARCHAR(30),

--     FOREIGN KEY (customer_id)
--     REFERENCES customers(customer_id)
-- );

-- CREATE TABLE order_items (
--     order_item_id INT PRIMARY KEY AUTO_INCREMENT,
--     order_id INT,
--     product_id INT,
--     quantity INT NOT NULL,

--     FOREIGN KEY (order_id)
--     REFERENCES orders(order_id),

--     FOREIGN KEY (product_id)
--     REFERENCES products(product_id)
-- );