-- ============================================
-- Lab 10: Viewing Database and Table Structure
-- Author: Imran Ahmad Sahak
-- Course: Database Systems (AUCA, Spring 2026)
-- ============================================

SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
ORDER BY table_name;

SELECT
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE table_name = 'students'
ORDER BY ordinal_position;

SELECT
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE table_name = 'courses'
ORDER BY ordinal_position;