-- for views

CREATE TABLE CUSTOMER007 (
    ID INT PRIMARY KEY,
    NAME VARCHAR(25),
    AGE INT,
    ADDRESS CHAR(25),
    SALARY INT
);

INSERT INTO CUSTOMER007 VALUES (1, 'Vimal', 32, 'Ahmedabad', 2000);
INSERT INTO CUSTOMER007 VALUES (2, 'Ramesh', 25, 'Delhi',     1500);
INSERT INTO CUSTOMER007 VALUES (3, 'Kamal', 23, 'Kota',      2000);
INSERT INTO CUSTOMER007 VALUES (4, 'Chaitali', 25, 'Mumbai', 6500);
INSERT INTO CUSTOMER007 VALUES (5, 'Hardik', 27, 'Bhopal',   8500);

CREATE VIEW CUSTOMER007_VIEW AS
SELECT NAME, AGE
FROM CUSTOMER007;


SELECT * FROM CUSTOMER007_VIEW;


UPDATE CUSTOMER007_VIEW
SET AGE = 35
WHERE NAME = 'Ramesh';

SELECT * FROM CUSTOMER007_VIEW;

-- do if needed " DROP VIEW CUSTOMER007_VIEW; "



-- for Triggers

CREATE TABLE emp (
    id INT PRIMARY KEY,
    salary INT
);

INSERT INTO emp VALUES (1, 10000);
INSERT INTO emp VALUES (2, 20000);

CREATE TABLE log_emp_details (
    eid INT,
    salary INT,
    edittime DATETIME
);

-- 1. Tables > select emp then execute emp 
-- 2. click on Triggers
-- 3. click in after insert then click on plus icon 
-- insert 
-- " INSERT INTO log_emp_details (eid, salary, edittime)
-- VALUES (NEW.id, NEW.salary, NOW()); "

-- this two lines between begin and end 
-- then apply , finish 


-- Insert a new employee
INSERT INTO emp VALUES (3, 15000);
INSERT INTO emp VALUES (4, 20000);


-- Check the log table to verify trigger fired
SELECT * FROM log_emp_details;





