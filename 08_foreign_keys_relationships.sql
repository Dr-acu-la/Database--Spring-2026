-- ============================================
-- Lab 8: Foreign Keys and Relationships
-- Author: Imran Ahmad Sahak
-- Course: Database Systems (AUCA, Spring 2026)
-- ============================================

DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    customer_name TEXT NOT NULL,
    email TEXT UNIQUE
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT,
    order_date DATE DEFAULT CURRENT_DATE,
    amount NUMERIC(10,2) CHECK (amount >= 0),
    CONSTRAINT fk_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
        ON DELETE CASCADE
);

INSERT INTO customers (customer_name, email)
VALUES
('Ali', 'ali@example.com'),
('Amina', 'amina@example.com');

INSERT INTO orders (customer_id, amount)
VALUES
(1, 150.00),
(2, 200.00),
(1, 75.50);

SELECT * FROM customers;
SELECT * FROM orders;