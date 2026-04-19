-- Create Database : (--CREATE DATABASE college_db; USE college_db;)--only if reqd

-- Q1. CREATE TABLE student

CREATE TABLE student (
    sid INT PRIMARY KEY,
    sname VARCHAR(50),
    age INT,
    marks INT,
    did INT
);

-- Q2. CREATE TABLE department

CREATE TABLE department (
    did INT,
    dname VARCHAR(50)
);

-- Q3. INSERT VALUES

INSERT INTO student VALUES
(1, 'Amit', 20, 85, 101),
(2, 'Neha', 21, 90, 102),
(3, 'Ravi', 19, 75, 101),
(4, 'Pooja', 22, 88, 103);
SELECT * FROM student;

INSERT INTO department VALUES
(101, 'Computer'),
(102, 'IT'),
(103, 'Electronics');
SELECT * FROM department;

-- Q4. UPDATE

UPDATE student
SET marks = 80
WHERE sid = 3;
SELECT * FROM student;

-- Q5. DELETE

DELETE FROM department
WHERE did = 103;
SELECT * FROM department;

-- Q6. MIN AGE

SELECT MIN(age) AS min_age
FROM student;

-- Q7. AVG MARKS

SELECT AVG(marks) AS average_marks
FROM student;

-- Q8. COUNT GROUP BY

SELECT did, COUNT(*) AS total_departments
FROM department
GROUP BY did;