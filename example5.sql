-- Suppliers table
CREATE TABLE suppliers (
    supplier_id TEXT PRIMARY KEY,
    supplier_name VARCHAR(100) NOT NULL
);

INSERT INTO suppliers (supplier_id, supplier_name)
VALUES
('S1','Samsung'),
('S2','Apple'),
('S3','Dell');

-- Products table
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100),
    price INT,
    supplier_id TEXT REFERENCES suppliers(supplier_id)
);

INSERT INTO products (product_name, price, supplier_id)
VALUES
('iPhone', 70000, 'S2'),
('Galaxy S21', 55000, 'S1'),
('MacBook', 120000, 'S2'),
('Dell Laptop', 60000, 'S3');

SELECT p.product_name, p.price, s.supplier_name
FROM products p
JOIN suppliers s ON p.supplier_id = s.supplier_id;
