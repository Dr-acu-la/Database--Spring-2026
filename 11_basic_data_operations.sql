-- ============================================
-- Lab 11: Basic Data Operations
-- Author: Imran Ahmad Sahak
-- Course: Database Systems (AUCA, Spring 2026)
-- ============================================

INSERT INTO students (name, email, department_id)
VALUES ('Bekzat', 'bekzat@auca.kg', 1);

SELECT * FROM students;

UPDATE students
SET email = 'bekzat_new@auca.kg'
WHERE name = 'Bekzat';

SELECT * FROM students
WHERE name = 'Bekzat';

DELETE FROM students
WHERE name = 'Bekzat';

SELECT * FROM students;