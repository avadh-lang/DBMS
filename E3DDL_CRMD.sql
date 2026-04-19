-- Create Database : (--CREATE DATABASE college_db; USE college_db;)--only if reqd

-- 1. CREATE TABLE
CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL
);

CREATE TABLE Student (
    stud_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    age INT CHECK (age > 0),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
);

-- 2. DISPLAY TABLE DESCRIPTION
DESC Student;
DESC Department;

-- 3. RENAME TABLE
RENAME TABLE Student TO Student_Details;

-- 4. ALTER TABLE

-- Add column
ALTER TABLE Student_Details
ADD email VARCHAR(100);
DESC Student_Details;

-- Modify column
ALTER TABLE Student_Details
MODIFY name VARCHAR(100);
DESC Student_Details;

-- Drop column
ALTER TABLE Student_Details
DROP COLUMN age;

-- Add constraint
ALTER TABLE Student_Details
ADD UNIQUE (email);

-- TRUNCATE TABLE 
TRUNCATE TABLE Student_Details;
DESC Student_Details;

-- 5. DROP TABLE
DROP TABLE Student_Details;
DROP TABLE Department;