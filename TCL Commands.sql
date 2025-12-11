--  TCL commands (Trasnsaction control langauage)

CREATE DATABASE DUMMY;
USE DUMMY;
CREATE TABLE employeeS (
    id INT ,
    name VARCHAR(50) NOT NULL,
    age INT CHECK (age > 18),
    gender VARCHAR(10) CHECK (gender IN ('Male', 'Female', 'Other')),
    role VARCHAR(50) NOT NULL
);

INSERT INTO employees (id, name, age, gender, role)
VALUES (101, 'Alice Johnson', 28, 'Female', 'Developer');

INSERT INTO employees (id, name, age, gender, role)
VALUES (102, 'Bob Smith', 35, 'Male', 'Manager');

INSERT INTO employees (id, name, age, gender, role)
VALUES (103, 'Charlie Brown', 24, 'Male', 'Intern');

INSERT INTO employees (id, name, age, gender, role)
VALUES (104, 'Diana Prince', 30, 'Female', 'Designer');

INSERT INTO employees (id, name, age, gender, role)
VALUES (105, 'Ethan Hunt', 40, 'Male', 'Team Lead');


select * from  employees;

START transaction;

UPDATE EMPLOYEES
SET NAME = "VAZID"
WHERE ID = 101;

select * from  employees;

ROLLBACK; -- ALL UNDOS TO ORIGINAL TABLE

UPDATE  employees
set name = "niteesh"
where id = 102;
savepoint s1;

ROLLBACK to s1;


UPDATE employee SET role = 'Lead' WHERE id = 102;
SAVEPOINT sp1;

UPDATE employee SET role = 'Director' WHERE id = 105;
SAVEPOINT SP2;

ROLLBACK TO sp2;  -- Undo only changes after sp1

COMMIT;

INSERT INTO students VALUES (1, 'Rahul');
SAVEPOINT s1;

INSERT INTO students VALUES (2, 'Amit');
SAVEPOINT s2;

ROLLBACK TO s1;   -- Removes Amit, keeps Rahul

COMMIT;           -- Saves Rahul permanently



-- CTE 

USE EMPLOYEE;
SELECT * FROM EMPLOYEE_TABLE;

 -- USING  CTE RETRIVING HAVING SUM SALARY MORE THAN 100000
 
 SELECT CITY,SUM(SALARY) FROM EMPLOYEE_TABLE  -- WITHOUT USING CTE WE USE HAVING
 WHERE CITY IS NOT NULL 
 GROUP BY CITY
 HAVING SUM(SALARY) > 100000;  
 
 -- USING CTE
 
WITH CITY_SALARY (CITY_NAME,SALARY) AS
		(SELECT CITY,SUM(SALARY) FROM EMPLOYEE_TABLE 
		WHERE CITY IS NOT NULL 
		GROUP BY CITY)
SELECT * FROM CITY_SALARY WHERE SALARY > 100000;

-- CTE 
CREATE DATABASE COMAPNY;
USE COMPANY;

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT,
    age INT,
    city VARCHAR(50),
    gender CHAR(1)
);

INSERT INTO employees (emp_id, emp_name, department, salary, age, city, gender) VALUES
(1, 'Rahul', 'IT', 68000, 28, 'Mumbai', 'M'),
(2, 'Priya', 'Human Resources', 33000, 30, 'Delhi', 'F'),
(3, 'Vikram', 'Sales', 38000, 32, 'Chennai', 'M'),
(4, 'Sneha', 'IT', 60000, 30, 'Bangalore', 'F'),
(6, 'Asha', 'Human Resources', 45000, 29, 'Delhi', 'F'),
(7, 'Manoj', 'IT', 50000, 27, 'Mumbai', 'M'),
(8, 'Deepak', 'Support', 33000, 31, 'Pune', 'M'),
(9, 'Neha', 'IT', 41000, 26, 'Chennai', 'F'),
(11, 'Arjun', 'IT', 72000, 40, 'Bangalore', 'M'),
(13, 'Jatin', 'Human Resources', 47000, 28, 'Mumbai', 'M'),
(14, 'Rohit', 'Sales', 39000, 24, 'Delhi', 'M'),
(15, 'Meera', 'Finance', 80000, 36, 'Chennai', 'F'),
(16, 'Rahul', 'IT', 55000, 30, NULL, 'M');

SELECT * FROM EMPLOYEES;

-- USING SUB QUERIES  NOT CTE
SELECT EMP_NAME FROM EMPLOYEES WHERE SALARY = (SELECT MAX(SALARY) FROM EMPLOYEES
WHERE GENDER = 'F');

-- MAX SAL OF FEMALE NAME  
WITH MAX_F_SAL (SALARY)  AS 
		(SELECT MAX(SALARY) FROM EMPLOYEES WHERE GENDER  = 'F')
SELECT EMP_NAME FROM EMPLOYEES E, MAX_F_SAL F WHERE E.SALARY = F.SALARY; 
        
        




 


