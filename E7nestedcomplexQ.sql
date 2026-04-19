-- Create Salesman table
CREATE TABLE Salesman (
    salesman_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50),
    commission DECIMAL(4,2)
);

-- Create Customers table
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    cust_name VARCHAR(50),
    city VARCHAR(50),
    grade INT,
    salesman_id INT
);

-- Create Orders table
CREATE TABLE Orders (
    ord_no INT PRIMARY KEY,
    purch_amt DECIMAL(10,2),
    ord_date DATE,
    customer_id INT,
    salesman_id INT
);

-- Insert into Salesman
INSERT INTO Salesman VALUES (5001, 'James Hoog', 'New York', 0.15);
INSERT INTO Salesman VALUES (5002, 'Nail Knite', 'Paris', 0.13);
INSERT INTO Salesman VALUES (5005, 'Pit Alex', 'London', 0.11);
INSERT INTO Salesman VALUES (5006, 'Mc Lyon', 'Paris', 0.14);
INSERT INTO Salesman VALUES (5007, 'Paul Adam', 'Rome', 0.13);
INSERT INTO Salesman VALUES (5003, 'Lauson Hen', 'San Jose', 0.12);

-- Insert into Customers
INSERT INTO Customers VALUES (3002, 'Nick Rimando', 'New York', 100, 5001);
INSERT INTO Customers VALUES (3007, 'Brad Davis',  'New York', 200, 5001);
INSERT INTO Customers VALUES (3005, 'Graham Zusi', 'California', 200, 5002);
INSERT INTO Customers VALUES (3008, 'Julian Green', 'London', 300, 5002);
INSERT INTO Customers VALUES (3004, 'Fabian Johnson', 'Paris', 300, 5006);
INSERT INTO Customers VALUES (3009, 'Geoff Cameron', 'Berlin', 100, 5003);
INSERT INTO Customers VALUES (3003, 'Jozy Altidor', 'Moscow', 200, 5007);
INSERT INTO Customers VALUES (3001, 'Brad Guzan', 'London', 100, 5005);

-- Insert into Orders
INSERT INTO Orders VALUES (70001, 150.5,  '2012-10-05', 3005, 5002);
INSERT INTO Orders VALUES (70009, 270.65, '2012-09-10', 3001, 5005);
INSERT INTO Orders VALUES (70002, 65.26,  '2012-10-05', 3002, 5001);
INSERT INTO Orders VALUES (70004, 110.50, '2012-08-17', 3009, 5003);
INSERT INTO Orders VALUES (70007, 948.50, '2012-09-10', 3005, 5002);
INSERT INTO Orders VALUES (70005, 2400.60,'2012-07-27', 3007, 5001);
INSERT INTO Orders VALUES (70008, 5760.00,'2012-09-10', 3002, 5001);
INSERT INTO Orders VALUES (70010, 1983.43,'2012-10-10', 3004, 5006);
INSERT INTO Orders VALUES (70003, 2480.40,'2012-10-10', 3009, 5003);
INSERT INTO Orders VALUES (70012, 250.45, '2012-06-27', 3008, 5002);
INSERT INTO Orders VALUES (70011, 75.29,  '2012-08-17', 3003, 5007);
INSERT INTO Orders VALUES (70013, 3045.60,'2012-04-25', 3002, 5001);



-- Write a query to display all the orders from the orders table issued by the salesman 'Paul Adam'. 
SELECT * FROM Orders
WHERE salesman_id = (
    SELECT salesman_id FROM Salesman
    WHERE name = 'Paul Adam'
);



 -- Write a query to display all the orders for the salesman who belongs to the city London. 
SELECT * FROM Orders
WHERE salesman_id IN (
    SELECT salesman_id FROM Salesman
    WHERE city = 'London'
);


 -- Write a query to find all the orders issued against the salesman who may works for customer whose id is 3007
SELECT * FROM Orders
WHERE salesman_id IN (
    SELECT salesman_id FROM Orders
    WHERE customer_id = 3007
);


-- Write a query to display all the orders which values are greater than the average order value for 10th October 2012 
SELECT * FROM Orders
WHERE purch_amt > (
    SELECT AVG(purch_amt) FROM Orders
    WHERE ord_date = '2012-10-10'
);

-- Write a query to find all orders attributed to a salesman in New york. 
SELECT * FROM Orders
WHERE salesman_id IN (
    SELECT salesman_id FROM Salesman
    WHERE city = 'New York'
);


 -- Write a query to display the commission of all the salesmen servicing customers in Paris 
SELECT commission FROM Salesman
WHERE salesman_id IN (
    SELECT salesman_id FROM Customers
    WHERE city = 'Paris'
);





