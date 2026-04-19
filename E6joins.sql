CREATE DATABASE college_db; 
USE college_db;

-- 1. CREATE TABLES 

CREATE TABLE Student (
    sid INT PRIMARY KEY,
    sname VARCHAR(50),
    age INT,
    marks INT,
    did INT
);

CREATE TABLE Department (
    did INT,
    dept_name VARCHAR(50)
);


-- 2. INSERT DATA

INSERT INTO Student VALUES
(1, 'Amit', 20, 85, 101),
(2, 'Neha', 21, 90, 102),
(3, 'Ravi', 19, 75, 101),
(4, 'Pooja', 22, 88, 103);

INSERT INTO Department VALUES
(101, 'Computer'),
(102, 'IT'),
(103, 'Electronics');


-- 3. INNER JOIN

SELECT Student.sname, Department.dept_name
FROM Student
INNER JOIN Department
ON Student.did = Department.did;


-- 4. LEFT JOIN

SELECT Student.sname, Department.dept_name
FROM Student
LEFT JOIN Department
ON Student.did = Department.did;


-- 5. RIGHT JOIN

SELECT Student.sname, Department.dept_name
FROM Student
RIGHT JOIN Department
ON Student.did = Department.did;


-- 6. FULL JOIN (USING UNION)

SELECT Student.sname, Department.dept_name
FROM Student
LEFT JOIN Department
ON Student.did = Department.did

UNION

SELECT Student.sname, Department.dept_name
FROM Student
RIGHT JOIN Department
ON Student.did = Department.did;


-- 7. SELF JOIN

SELECT A.sname, B.sname
FROM Student A
JOIN Student B
ON A.did = B.did AND A.sid <> B.sid;


-- 8. CARTESIAN JOIN

SELECT Student.sname, Department.dept_name
FROM Student
CROSS JOIN Department;