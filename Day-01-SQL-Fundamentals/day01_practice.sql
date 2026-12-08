-- Day 01: SQL Fundamentals
-- Database: PostgreSQL

-- 1. Display all students
SELECT * FROM Students;

-- 2. Students older than 20
SELECT *
FROM Students
WHERE age > 20;

-- 3. Sort students by age
SELECT name, age
FROM Students
ORDER BY age DESC;

-- 4. Display unique cities
SELECT DISTINCT city
FROM Students;

-- 5. Students from Mumbai and older than 20
SELECT *
FROM Students
WHERE city = 'Mumbai'
AND age > 20;

-- 6. Students whose names start with R
SELECT *
FROM Students
WHERE name LIKE 'R%';

-- 7. Students with missing city values
SELECT *
FROM Students
WHERE city IS NULL;
