-- ============================================
-- Lab 13: Aggregate Functions
-- Author: Imran Ahmad Sahak
-- Course: Database Systems (AUCA, Spring 2026)
-- ============================================

SELECT COUNT(*) AS total_students
FROM students;

SELECT
    department_id,
    COUNT(*) AS student_count
FROM students
GROUP BY department_id
ORDER BY department_id;

SELECT
    course_id,
    COUNT(*) AS total_enrollments
FROM enrollments
GROUP BY course_id
ORDER BY total_enrollments DESC;

SELECT
    instructor_id,
    COUNT(*) AS courses_taught
FROM courses
GROUP BY instructor_id
ORDER BY courses_taught DESC;

SELECT
    department_id,
    COUNT(*) AS student_count
FROM students
GROUP BY department_id
HAVING COUNT(*) > 1
ORDER BY student_count DESC;