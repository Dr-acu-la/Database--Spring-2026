-- ============================================
-- Lab 9: Database Design Basics
-- Author: Imran Ahmad Sahak
-- Course: Database Systems (AUCA, Spring 2026)
-- ============================================

DROP TABLE IF EXISTS borrowings;
DROP TABLE IF EXISTS books;
DROP TABLE IF EXISTS authors;

CREATE TABLE authors (
    author_id SERIAL PRIMARY KEY,
    author_name TEXT NOT NULL
);

CREATE TABLE books (
    book_id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    author_id INT REFERENCES authors(author_id),
    published_year INT CHECK (published_year > 0)
);

CREATE TABLE borrowings (
    borrowing_id SERIAL PRIMARY KEY,
    book_id INT REFERENCES books(book_id),
    borrower_name TEXT NOT NULL,
    borrow_date DATE DEFAULT CURRENT_DATE
);

INSERT INTO authors (author_name)
VALUES
('George Orwell'),
('J.K. Rowling');

INSERT INTO books (title, author_id, published_year)
VALUES
('1984', 1, 1949),
('Animal Farm', 1, 1945),
('Harry Potter', 2, 1997);

INSERT INTO borrowings (book_id, borrower_name)
VALUES
(1, 'Imran'),
(3, 'Amina');

SELECT * FROM authors;
SELECT * FROM books;
SELECT * FROM borrowings;