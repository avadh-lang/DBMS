-- Create compstud table (used in procedure)
CREATE TABLE compstud (
    sid INT,
    sname VARCHAR(50),
    address VARCHAR(50)
);

INSERT INTO compstud VALUES (1, 'Nita', 'Vasai');
INSERT INTO compstud VALUES (2, 'Sun',  'Vrar');
INSERT INTO compstud VALUES (3, 'Nile', 'Vasai');
INSERT INTO compstud VALUES (4, 'Priya','Dubai');

SELECT * FROM compstud;


-- 1. click on StoredProcedures and create stored procedure

-- CREATE PROCEDURE `new_procedure` ()
-- BEGIN
-- 	SELECT * FROM compstud;
-- END

-- 2. Apply
-- 3. Apply 
-- 4. Finish

 
-- 5. Stored Procedures > new_procedure (Click on excecute)
-- FIND       " call exam.new_procedure(); "
-- where exam is your database name 

-- select and execute  " call exam.new_procedure(); "


-- for functions
-- 1. Functions >  Create Function

-- CREATE FUNCTION `new_function` (id INT)
-- RETURNS varchar(50)
-- DETERMINISTIC
-- BEGIN
-- DECLARE result VARCHAR(50);
--     SELECT sname INTO result
--     FROM compstud
--     WHERE sid = id;
--     RETURN result;
-- END

-- 2. Apply 
-- 3. Apply
-- 4. Finish

-- 5. Functions > new_function   execute  enter id=1 
-- we got new_function  "select exam.new_function(1);"


