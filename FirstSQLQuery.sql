-- ============================================
-- First SQL Query
-- Author: Imran Ahmad Sahak
-- Course: Database Systems (AUCA, Spring 2026)
-- ============================================

SELECT * FROM students;

SELECT name, email FROM students;

SELECT name, email
FROM students
WHERE department_id = 1;

SELECT name
FROM students
ORDER BY name;

SELECT *
FROM students
LIMIT 3;