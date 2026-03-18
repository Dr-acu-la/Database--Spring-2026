-- ============================================
-- Lab 15: Advanced Querying
-- Author: Imran Ahmad Sahak
-- Course: Database Systems (AUCA, Spring 2026)
-- ============================================

SELECT name
FROM students
WHERE department_id = (
    SELECT id
    FROM departments
    WHERE name = 'Computer Science'
);

SELECT name
FROM students
WHERE id IN (
    SELECT student_id
    FROM enrollments
);

SELECT name
FROM students
WHERE id NOT IN (
    SELECT student_id
    FROM enrollments
);

SELECT s.name
FROM students s
WHERE EXISTS (
    SELECT 1
    FROM enrollments e
    WHERE e.student_id = s.id
);

SELECT 
    department_id,
    COUNT(*) AS total_students,
    CASE
        WHEN COUNT(*) > 2 THEN 'Large'
        ELSE 'Small'
    END AS size_category
FROM students
GROUP BY department_id;