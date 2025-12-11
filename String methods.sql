CREATE DATABASE LATEST;

USE LATEST;

CREATE TABLE EMP (EMP_ID INT  PRIMARY KEY, EMP_NAME VARCHAR(20), DEPARTMENT VARCHAR(20) NOT NULL,
SALARY INT NOT NULL, AGE INT CHECK (AGE>=18), CITY VARCHAR(30),GENDER CHAR(1));

INSERT INTO EMP (EMP_ID, EMP_NAME, DEPARTMENT, SALARY, AGE, CITY, GENDER)
VALUES
(1, 'Rahul', 'IT', 68000, 28, 'Mumbai', 'M'),
(2, 'Priya', 'Human Resources', 53000, 28, 'Delhi', 'F'),
(3, 'Vikram', 'Sales', 39900, 32, 'Chennai', 'M'),
(4, 'Sneha', 'IT', 60000, 30, 'Bangalore', 'F'),
(6, 'Asha', 'Human Resources', 45000, 29, 'Delhi', 'F'),
(7, 'Manoj', 'IT', 55000, 27, 'Mumbai', 'M'),
(8, 'Deepak', 'Support', 33000, 31, 'Pune', 'M'),
(9, 'Neha', 'IT', 41000, 26, 'Chennai', 'F'),
(11, 'Arjun', 'IT', 72000, 40, 'Bangalore', 'M'),
(13, 'Jatin', 'Human Resources', 56400, 32, 'Mumbai', 'M'),
(14, 'Rohit', 'Sales', 39000, 24, 'Delhi', 'M'),
(15, 'Meera', 'Finance', 80000, 36, 'Chennai', 'F'),
(16, 'Rahul', 'IT', 55000, 30, NULL, 'M');

-- Show employees whose city is either Delhi or Mumbai. 
SELECT EMP_NAME,CITY FROM EMP 
WHERE CITY = "DELHI" OR "MUMBAI"; 

-- USING STORED PROCEDURE
DELIMITER %%
CREATE procedure EMP_NAMES(IN P_CITY VARCHAR(20))
BEGIN
	SELECT EMP_NAME FROM EMP 
	WHERE CITY = P_CITY;

END %%
DELIMITER ;
CALL EMP_NAMES("DELHI");

-- List employees whose salary is above the overall average salary. 

SELECT SUM(SALARY) FROM emp
;

-- Find employees whose names start and end with the same letter.
select EMP_NAME FROM emp
WHERE LEFT(EMP_NAME,1) = RIGHT(EMP_NAME,1);

-- list employees aged between 28 and 35, sorted by salary.
SELECT EMP_NAME,AGE FROM EMP
WHERE AGE BETWEEN 28 AND 35
ORDER BY SALARY;

-- Show the youngest employee from each department.

SELECT EMP_NAME FROM EMP WHERE AGE = (SELECT MIN(AGE) FROM EMP); 
SELECT EMP_NAME, DEPARTMENT, AGE
FROM EMP
WHERE (DEPARTMENT, AGE) IN (
    SELECT DEPARTMENT, MIN(AGE)
    FROM EMP
    GROUP BY DEPARTMENT
);

-- List employees whose salary is above the overall average salary.
SELECT EMP_NAME FROM EMP WHERE SALARY > (SELECT AVG(SALARY) FROM EMP);

-- Find cities that have more than 2 employee. 
SELECT CITY,COUNT(*) FROM emp
GROUP BY CITY
HAVING COUNT(*) > 2;

-- Find employees whose names does not start with a vowel (A, E, I, O, U).
SELECT EMP_NAME FROM EMP
WHERE EMP_NAME NOT LIKE "%A" OR "%E" OR "%I" OR "%O" OR "%U";

SELECT EMP_NAME FROM EMP
WHERE LEFT(EMP_NAME,1) NOT IN ("A","E","I","O","U");

-- Find employees whose name does NOT contain the letter 'a'. 
SELECT EMP_NAME FROM EMP; 
SELECT EMP_NAME
FROM EMP
WHERE EMP_NAME NOT LIKE '%a%';

-- Find employees whose names contain the letter 'n' in the last two positions.
SELECT EMP_NAME FROM emp
WHERE RIGHT(EMP_NAME,1) != "N" AND RIGHT(EMP_NAME,2) !="N";

SELECT EMP_NAME FROM emp
WHERE EMP_NAME LIKE "______";


-- employees in DEPT USING STORAGE PROCEDURE
DELIMITER %%
CREATE procedure DEPT_EMP(IN P_DEPARTMENT VARCHAR(20))
BEGIN
SELECT EMP_NAME FROM EMP
WHERE DEPARTMENT = P_DEPARTMENT;
END %%
DELIMITER ;
CALL DEPT_EMP("IT");

SELECT * FROM EMP;


DELIMITER %%
CREATE procedure DEPT_E(IN DEPT VARCHAR(20))
BEGIN
SELECT count(*) from EMP
WHERE DEPARTMENT = DEPT;
END %%
DELIMITER ;
DROP PROCEDURE DEPT_E;
CALL DEPT_E("IT");
Call dept_e('Support');



-- STRING METHODS

SELECT CONCAT_WS("HELLO","WORLD","*");

SELECT LEFT("HELLO",1) , RIGHT("WORLD",2);

SELECT REPLACE("HELLO WORLD","WORLD","VAZID") AS DET;

SELECT LTRIM("   HELLO CHOTU ");

SELECT substr("WELCOME",2,3);

SELECT 



