-- ============================================
-- Lab 6: Tables, Data Types and Constraints
-- Author: Imran Ahmad Sahak
-- Course: Database Systems (AUCA, Spring 2026)
-- ============================================

DROP TABLE IF EXISTS test_products;

CREATE TABLE test_products (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    price NUMERIC(10,2) NOT NULL CHECK (price >= 0),
    sku TEXT UNIQUE
);

INSERT INTO test_products (name, price, sku)
VALUES
('Laptop', 1200.00, 'SKU001'),
('Mouse', 25.50, 'SKU002'),
('Keyboard', 75.00, 'SKU003');

SELECT * FROM test_products;