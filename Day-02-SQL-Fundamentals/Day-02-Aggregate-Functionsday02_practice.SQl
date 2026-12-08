
-- Day 2: Aggregate Functions
-- Topics: COUNT, SUM, AVG, MIN, MAX, GROUP BY, HAVING

-- 1. Count all students
SELECT COUNT(*)
FROM Students;

-- 2. Count non-NULL cities
SELECT COUNT(city)
FROM Students;

-- 3. Count unique cities
SELECT COUNT(DISTINCT city)
FROM Students;

-- 4. Calculate total, average, minimum and maximum age
SELECT
    SUM(age),
    AVG(age),
    MIN(age),
    MAX(age)
FROM Students;

-- 5. Count students in each city
SELECT city, COUNT(*)
FROM Students
GROUP BY city;

-- 6. Calculate total age in each city
SELECT city, SUM(age)
FROM Students
GROUP BY city;

-- 7. Calculate average age in each city
SELECT city, AVG(age)
FROM Students
GROUP BY city;

-- 8. Show cities with more than 2 students
SELECT city, COUNT(*) AS total
FROM Students
GROUP BY city
HAVING COUNT(*) > 2;

-- 9. Average age by city for students older than 19
SELECT city, AVG(age) AS average_age
FROM Students
WHERE age > 19
GROUP BY city;

-- 10. Count students in each course, showing courses
-- with at least 3 students
SELECT course, COUNT(*) AS total
FROM Students
GROUP BY course
HAVING COUNT(*) >= 3;
