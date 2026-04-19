-- Create Database : (--CREATE DATABASE college_db; USE college_db;)--only if reqd
-- 1. CREATE TABLE

CREATE TABLE student (
    sid INT PRIMARY KEY,
    sname VARCHAR(50),
    age INT,
    marks INT,
    did INT
);

CREATE TABLE department (
    did INT,
    dname VARCHAR(50)
);

-- 2. INSERT VALUES

INSERT INTO student VALUES
(1, 'Amit', 20, 85, 101),
(2, 'Neha', 21, 90, 102),
(3, 'Raj', 19, 75, 101),
(4, 'Pooja', 22, 88, 103);

INSERT INTO department VALUES
(101, 'Computer'),
(102, 'IT'),
(103, 'Electronics');

-- 3. RETRIEVE ALL ATTRIBUTES

SELECT * FROM student;
SELECT * FROM department;

-- 4. UPDATE TABLE

UPDATE student
SET marks = 80
WHERE sid = 3;
SELECT * FROM student;

-- 5. DELETE RECORD

DELETE FROM department
WHERE did = 103;
SELECT * FROM department;