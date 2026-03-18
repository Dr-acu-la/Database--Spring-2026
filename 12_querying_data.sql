-- ============================================
-- Lab 12: Querying Data
-- Author: Imran Ahmad Sahak
-- Course: Database Systems (AUCA, Spring 2026)
-- ============================================

SELECT *
FROM students
WHERE department_id = 1;

SELECT *
FROM students
WHERE name LIKE 'A%';

SELECT
    name,
    department_id,
    CASE
        WHEN department_id = 1 THEN 'Computer Science'
        WHEN department_id = 2 THEN 'Business'
        WHEN department_id = 3 THEN 'Medicine'
        ELSE 'Unknown'
    END AS department_name
FROM students;

SELECT s.name
FROM students s
WHERE EXISTS (
    SELECT 1
    FROM enrollments e
    WHERE e.student_id = s.id
);

WITH spring_enrollments AS (
    SELECT *
    FROM enrollments
    WHERE semester = '2026-Spring'
)
SELECT *
FROM spring_enrollments;