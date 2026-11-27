-- USE sales_analysis;

-- INSERT INTO customers
-- (customer_id, customer_name, email, city, country)
-- VALUES
-- (1, 'Rahul Sharma', 'rahul@gmail.com', 'Hyderabad', 'India'),
-- (2, 'Priya Reddy', 'priya@gmail.com', 'Bangalore', 'India'),
-- (3, 'Arjun Kumar', 'arjun@gmail.com', 'Chennai', 'India'),
-- (4, 'Sneha Patel', 'sneha@gmail.com', 'Mumbai', 'India'),
-- (5, 'Kiran Rao', 'kiran@gmail.com', 'Delhi', 'India'),
-- (6, 'Ananya Singh', 'ananya@gmail.com', 'Pune', 'India'),
-- (7, 'Vikram Das', 'vikram@gmail.com', 'Kolkata', 'India'),
-- (8, 'Meera Nair', 'meera@gmail.com', 'Kochi', 'India');

-- INSERT INTO products
-- (product_id, product_name, category, price)
-- VALUES
-- (1, 'Laptop', 'Electronics', 55000),
-- (2, 'Mobile Phone', 'Electronics', 25000),
-- (3, 'Headphones', 'Accessories', 2000),
-- (4, 'Keyboard', 'Accessories', 1500),
-- (5, 'Office Chair', 'Furniture', 8000),
-- (6, 'Table', 'Furniture', 12000),
-- (7, 'Smart Watch', 'Electronics', 5000),
-- (8, 'Mouse', 'Accessories', 800);


-- INSERT INTO orders
-- (order_id, customer_id, order_date, status)
-- VALUES
-- (101, 1, '2026-01-05', 'Delivered'),
-- (102, 2, '2026-01-10', 'Delivered'),
-- (103, 3, '2026-01-15', 'Pending'),
-- (104, 4, '2026-02-02', 'Delivered'),
-- (105, 5, '2026-02-10', 'Cancelled'),
-- (106, 6, '2026-02-18', 'Delivered'),
-- (107, 7, '2026-03-01', 'Delivered'),
-- (108, 8, '2026-03-05', 'Pending'),
-- (109, 1, '2026-03-12', 'Delivered'),
-- (110, 2, '2026-03-20', 'Delivered');


--  INSERT INTO order_items
--  (order_item_id, order_id, product_id, quantity)
--  VALUES
--  (1, 101, 1, 1),
--  (2, 101, 3, 2),
--  (3, 102, 2, 1),
--  (4, 102, 8, 2),
--  (5, 103, 4, 1),
-- (6, 104, 5, 1),
-- (7, 104, 3, 1),
-- (8, 105, 6, 1),
-- (9, 106, 7, 2),
-- (10, 106, 8, 1),
-- (11, 107, 1, 1),
-- (12, 107, 4, 2),
-- (13, 108, 2, 1),
-- (14, 109, 3, 3),
-- (15, 109, 8, 1),
-- (16, 110, 6, 1);

show databases;