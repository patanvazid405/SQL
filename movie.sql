CREATE DATABASE STORE;
CREATE DATABASE IF NOT exists STORE;

SHOW DATABASES;
SHOW TABLES;

USE STORE;

SHOW  DATABASES;

DROP database DUMMY;
DROP DATABASE IF exists DUMMY;

/* TABLE QUERIES*/
CREATE TABLE STUDENT_1 ( ROLL_NO INT NOT NULL UNIQUE, NAME VARCHAR(50) PRIMARY KEY);

INSERT INTO STUDENT_1 (ROLL_NO,NAME)  VALUES (1325,'VAZID'),
											(1321,'NITEESH'),
                                            (1350,'NIKHIL'),
                                            (1319,'SATISH');
SELECT * FROM STUDENT_1;   

/* PRACTISE-1*/

CREATE DATABASE EMP;

USE EMP;

CREATE TABLE EMPLOYEE (ID INT PRIMARY KEY, NAME VARCHAR(50),SAL BIGINT NOT NULL);

INSERT INTO EMPLOYEE (ID,NAME,SAL) VALUES (101,'VAZID',50000),
										   (104,'VENKAT',60000),
                                           (102,'KARTHIK',40000),
                                           (100,'SAMPATH',10000);
									
SELECT * FROM EMPLOYEE;

/*CONSTRAINTS*/

CREATE TABLE  TEMP2(ID INT PRIMARY KEY, SALARY INT DEFAULT 20000);

INSERT INTO TEMP2(ID) VALUES(101);
INSERT INTO TEMP2(ID) VALUES(101);

SELECT * FROM TEMP2;

CREATE TABLE STUDENTS(ROLL_NO INT , NAME VARCHAR(20)NOT NULL ,MARKS INT NOT NULL,GRADE VARCHAR(10), CITY VARCHAR(50));

INSERT INTO STUDENTS(ROLL_NO,NAME,GRADE,CITY) VALUES (101,"VAZID",99,"A","NELLORE"),
													(102,"VIJAY",80,"B","KADAPA"),
                                                    (103,"KARTHIK",70,"C","GUNTUR"),
                                                    (104,"VENKAT",90,"A","GUDUR"),
                                                    (105,"KARTHIK",60,"D","GUNTUR");
                                                    
                                                    
                                                    
  SELECT * FROM STUDENT_3
  WHERE GRADE="A";
                                                    
SELECT NAME,CITY FROM STUDENT_3
WHERE CITY="NELLORE";




DROP TABLE STUDENT_3;





						

