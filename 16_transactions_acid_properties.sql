-- ============================================
-- Lab 16: Transactions and ACID Properties
-- Author: Imran Ahmad Sahak
-- Course: Database Systems (AUCA, Spring 2026)
-- ============================================

BEGIN;

INSERT INTO students (name, email, department_id)
VALUES ('Test User', 'test@auca.kg', 1);

SELECT * FROM students
WHERE name = 'Test User';

ROLLBACK;

SELECT * FROM students
WHERE name = 'Test User';

BEGIN;

INSERT INTO students (name, email, department_id)
VALUES ('Final User', 'final@auca.kg', 2);

COMMIT;

SELECT * FROM students
WHERE name = 'Final User';