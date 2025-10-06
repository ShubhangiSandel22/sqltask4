-- Customers Table
CREATE TABLE customers (
    cust_id TEXT PRIMARY KEY,
    cust_name VARCHAR(50) NOT NULL
);

INSERT INTO customers (cust_id, cust_name)
VALUES
('CU1','Rahul'),
('CU2','Priya'),
('CU3','Karan');

-- Orders Table
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    product VARCHAR(50),
    amount INT,
    cust_id TEXT REFERENCES customers(cust_id)
);

INSERT INTO orders (product, amount, cust_id)
VALUES
('Shoes', 2000, 'CU1'),
('Mobile', 15000, 'CU2'),
('Watch', 3000, 'CU1'),
('Laptop', 40000, 'CU3');

-- JOIN query
SELECT o.order_id, o.product, o.amount, c.cust_name
FROM orders o
JOIN customers c ON o.cust_id = c.cust_id;
