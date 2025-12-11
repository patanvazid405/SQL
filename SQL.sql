CREATE DATABASE MOBILE;

USE MOBILE;


CREATE TABLE MOBILE(NAME VARCHAR(100), BRAND_NAME VARCHAR(50) UNIQUE, PRICE BIGINT);

INSERT INTO MOBILE (NAME,BRAND_NAME,PRICE) VALUES ("IQ Z6","IQOO",12342),
												("NORD 2","ONE PLUS ",33300),
                                                ("IPHONE 15","IPHONE ",52000),
                                                ("A 13 ","SAMSUNG",10000),
                                                ("POCO M3","POCO",1342);

select  NAME,PRICE from MOBILE
ORDER BY PRICE desc;


DROP TABLE MOBILE;

/*/AGRRIGATE FUNCTIONS*/
/*COUNT,MAX,MIN,AVG,SUM*/

SELECT COUNT(*) FROM MOBILE;

SELECT  MAX(PRICE) FROM MOBILE;

SELECT AVG(PRICE) FROM MOBILE;

SELECT MIN(PRICE) FROM MOBILE;


CREATE TABLE STUDENT(NAME VARCHAR(20), GRADE VARCHAR(12),DEPT VARCHAR(10) , CITY VARCHAR(60));

INSERT INTO STUDENT (NAME,GRADE,DEPT,CITY) VALUES 
          ("VAZID", "A", "CSE" , "NELLORE"),
           ("NIKHIL", "A", "CIVIL","KADAPA"),
            ("SATISH", "B", "BIOCHEM", "RAJAMUNDRY"),
             ("NITEESH", "A", "EEE", "KAVALI"),
              ("KARTHILK","B","MECH", "NELLORE"),
               ("VENKATSAI","C","ECE","GUDUR");
               
               
SELECT  DEPT,COUNT(NAME) 
FROM STUDENT 
GROUP BY DEPT;
          
 SELECT 
    CITY, COUNT(NAME)
FROM
    STUDENT
GROUP BY CITY
HAVING MAX(GRADE) = 'C';
 
 /*UPDATE*/
 
 SET SQL_SAFE_UPDATES = 0;
 
 UPDATE STUDENT 
 SET GRADE = "A"
 WHERE GRADE = "C";
 
 UPDATE STUDENT
 SET CITY="CHENNAI"
 WHERE CITY="NELLORE";
 
 UPDATE STUDENT
SET GRADE = "C"
WHERE CITY="KAVALI";
 
 SELECT * FROM STUDENT;
 
 /*DELETE*/
 
DELETE FROM STUDENT
WHERE GRADE ="C";

CREATE DATABASE DUMMY;
USE DUMMY;

CREATE TABLE Movies (
    movie_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255),
    release_year YEAR,
    genre VARCHAR(100),
    language VARCHAR(50) DEFAULT 'Telugu',
    duration_minutes INT,
    rating DECIMAL(3, 1)
);

CREATE TABLE Box_Office (
    box_office_id INT PRIMARY KEY AUTO_INCREMENT,
    movie_id INT,
    budget BIGINT,
    box_office_collection BIGINT,
    FOREIGN KEY (movie_id) REFERENCES Movies(movie_id)
    /*ON DELETE CASCADE*/
    ON UPDATE CASCADE
);

INSERT INTO Movies (title, release_year, genre, language, duration_minutes, rating)
VALUES ('Baahubali: The Beginning', 2015, 'Action', 'Telugu', 159, 8.2),
       ('Ala Vaikunthapurramuloo', 2020, 'Drama', 'Telugu', 165, 7.4),
       ('RRR', 2022, 'Action', 'Telugu', 187, 8.8),
       ('Eega', 2012, 'Fantasy', 'Telugu', 134, 7.7),
       ('Sye', 2004, 'Sports', 'Telugu', 172, 7.1);
       
INSERT INTO Box_Office (movie_id, budget, box_office_collection)
VALUES (1, 1800000000, 6000000000),
          (2, 1000000000, 2600000000),
            (3, 5500000000, 12000000000),
             (4, 400000000, 1250000000),
                (5, 150000000, 350000000);

 DELETE from movies
    where movie_id = 4;
 
 UPDATE  MOVIES
 SET MOVIE_ID = 12
 WHERE MOVIE_ID = 1;
 
 /*ALTER*/
 
 ALTER TABLE MOVIES
 ADD Director_id INT;
 
 ALTER TABLE MOVIES
 MODIFY  RATING DECIMAL(4,1);
 
 ALTER TABLE MOVIES
 DROP  COLUMN director_id;

/*OPEARTIONS*/   
RENAME TABLE MOVIES to FILMS; 

DROP TABLE MOVIES;
TRUNCATE TABLE FILMS;
  
 select   * from Box_Office ; 
    
SELECT* FROM FILMS;   

/*JOINS*/

create database coder;
use coder;

CREATE TABLE students (STUDENT_ID INT ,NAME VARCHAR(20));

INSERT INTO students (STUDENT_ID, NAME) VALUES 
                          (121,"vazid"),
                          (130,"satish"),
                          (341,"venkat");
                          
CREATE TABLE courses (STUDENT_ID INT ,course VARCHAR(20));  
INSERT INTO COURSES (STUDENT_ID, COURSE) VALUES 
                          (121,"MERN"),
                          (120,"JAVA"),
                          (301,"PYTHON"),
                          (130,"SQL");
					
/* INNER JOIN */

SELECT * FROM STUDENTS
INNER JOIN COURSES
ON STUDENTS.STUDENT_ID = COURSES.STUDENT_ID; 
 
/*LEFT JOIN*/
SELECT * 
FROM STUDENTS AS S
LEFT JOIN COURSES AS C
ON S.student_id = C.student_id; 

/*RIGHT JOIN*/
SELECT *
FROM STUDENTS 
RIGHT JOIN COURSES 
ON STUDENTS.student_id =  COURSES.student_id;

/*FULL OUTER JOIN */
SELECT * 
FROM STUDENTS AS S
LEFT JOIN COURSES AS C
ON S.student_id = C.student_id
UNION
SELECT *
FROM STUDENTS 
RIGHT JOIN COURSES 
ON STUDENTS.student_id =  COURSES.student_id;

/* LEFT EXLCLUISVE JOIN */
SELECT * 
FROM STUDENTS AS S
LEFT JOIN COURSES AS C
ON S.student_id = C.student_id
WHERE C.student_id is null;

/*RIGHT EXLCLUISVE JOIN */
SELECT * 
FROM STUDENTS AS S
RIGHT JOIN COURSES AS C     
ON S.student_id = C.student_id
WHERE C.student_id IS NULL;

                   
                          
SELECT * FROM STUDENTS;
SELECT * FROM COURSES;

/*SELF JOIN*/

CREATE TABLE employee(
    id INT PRIMARY KEY,
    name VARCHAR(50),
    manager_id INT
);

INSERT INTO employee (id, name, manager_id)
VALUES
(101, "adam", 103),
(102, "bob", 104),
(103, "casey", NULL),
(104, "donald", 103);

SELECT a.name as manager , b.name as employee
FROM employee as a
JOIN employee as b
ON  a.id = b.manager_id;
  
/*Union*/


/*sub Query*/
CREATE TABLE Grady (roll_no INT, Name varchar(20),Marks INT, grade CHAR,city varchar(10));

INSERT INTO Grady (roll_no,Name,Marks,grade,city) values 
         (101,"anil",78,"A","HYD"),
         (102,"bhumika",90,"A","CHN"),
         (103,"chetan",89,"B","BLR"),
         (104,"druv",80,"B","KL"),
         (106,"farah",95,"C","AP");
         
SELECT AVG(marks) 
FROM Grady;

SELECT name,marks
FROM  Grady
WHERE MARKS > (SELECT AVG(marks) FROM Grady);

select roll_no ,name
from grad
WHERE roll_no%2 =0 ; 

SELECT roll_no,name
FROM Grad
Where roll_no IN (select roll_no 
from grad
WHERE roll_no%2 =0 );


Create view view1 as
SELECT name,roll_no,marks from grad;

select * From view1;

         
         

                       

                      
                          
   









 




