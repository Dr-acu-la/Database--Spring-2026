-- ============================================
-- Lab 14: Joining Tables
-- Author: Imran Ahmad Sahak
-- Course: Database Systems (AUCA, Spring 2026)
-- ============================================

SELECT 
    s.name AS student_name,
    d.name AS department_name
FROM students s
INNER JOIN departments d
    ON s.department_id = d.id;

SELECT 
    s.name,
    d.name AS department_name
FROM students s
LEFT JOIN departments d
    ON s.department_id = d.id;

SELECT 
    s.name,
    d.name AS department_name
FROM students s
RIGHT JOIN departments d
    ON s.department_id = d.id;

SELECT 
    s.name AS student_name,
    c.name AS course_name,
    e.semester
FROM students s
JOIN enrollments e
    ON s.id = e.student_id
JOIN courses c
    ON e.course_id = c.id;

SELECT 
    e.first_name,
    p.name AS position
FROM employees e
CROSS JOIN positions p;