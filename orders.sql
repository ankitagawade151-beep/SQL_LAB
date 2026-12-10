create database orders;
use orders;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
CREATE TABLE order_details (
    order_detail_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
INSERT INTO customers VALUES
(1, 'Amit Sharma', 'amit@gmail.com', 'Mumbai'),
(2, 'Neha Verma', 'neha@gmail.com', 'Pune'),
(3, 'Rahul Mehta', 'rahul@gmail.com', 'Delhi'),
(4, 'Priya Singh', 'priya@gmail.com', 'Bangalore');

INSERT INTO products VALUES
(101, 'Laptop', 'Electronics', 55000.00),
(102, 'Mobile Phone', 'Electronics', 25000.00),
(103, 'Headphones', 'Accessories', 3000.00),
(104, 'Office Chair', 'Furniture', 12000.00);

INSERT INTO orders VALUES
(1001, 1, '2025-01-05', 'Delivered'),
(1002, 2, '2025-01-06', 'Pending'),
(1003, 1, '2025-01-08', 'Cancelled'),
(1004, 3, '2025-01-09', 'Delivered');

INSERT INTO order_details VALUES
(1, 1001, 101, 1),
(2, 1001, 103, 2),
(3, 1002, 102, 1),
(4, 1003, 104, 1),
(5, 1004, 101, 1),
(6, 1004, 103, 1);

select * from customers;
select * from order_details;
select * from orders;
select * from products;



-- display the product_id and product_name of products whose product_id does not appear in order_details
select product_id,product_name from products
where product_id not in(
select product_id from order_details);


-- display the customer details for cutomers who have at least one order with status "delivered".
select * from customers
where customer_id in(
select customer_id from orders
where status ="delivered");

-- display products whose price is greater than the price of at least one product in the 'furniture' category.
select * from products
where price >any(
 SELECT price
    FROM products
    WHERE category = 'furniture');
    
    -- display the products whose price is greater than the price of every product in the 'accessories' category.
select * from products
where price >(
SELECT price FROM products
    WHERE category = 'Accessories');
    
    -- display the order_id,customer_id, and order_date for each customers earlist order.
select * FROM orders
where(customer_id,order_date)in(
select customer_id,max(order_date) as order_date from  orders
group by customer_id);

-- 1 find the name of customers who have placed at least one order
SELECT customer_name FROM customers
WHERE customer_id IN (
SELECT customer_id FROM orders);

-- 2 find the product name that have been ordered at least once
SELECT product_name FROM products
WHERE product_id IN (
SELECT product_id FROM order_details);

-- 3 find the order id where the product ordered was laptop 
SELECT order_id FROM order_details
WHERE product_id IN (
SELECT product_id FROM products
WHERE product_name = 'Laptop');

-- 4 find the name of customers who have not placed any order
SELECT customer_name FROM customers
WHERE customer_id NOT IN (
SELECT customer_id FROM orders);

-- 5  find the product with the highest price
SELECT * FROM products
WHERE price = (
SELECT MAX(price) FROM products);

-- 6  find the names of product that where never orders
SELECT product_name FROM products
WHERE product_id NOT IN (
SELECT product_id FROM order_details);

-- 7 find product that cost more than the average product price
 SELECT *FROM products
WHERE price > (
SELECT AVG(price) FROM products);

-- 8 find order id that contain a product price below 5000
select order_id from order_details
where product_id=(
select product_id from products
where price<5000);

-- 9 list all orders placed after the first order placed in the database
SELECT * FROM orders
WHERE order_date > (
SELECT MIN(order_date) FROM orders);

-- 10 find the product with the lowest price
SELECT * FROM products
WHERE price = (
SELECT MIN(price)FROM products);
