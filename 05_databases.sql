-- ============================================
-- Lab 5: Databases
-- Author: Imran Ahmad Sahak
-- Course: Database Systems (AUCA, Spring 2026)
-- ============================================

SELECT current_database();

SELECT current_user;

SELECT datname
FROM pg_database
ORDER BY datname;