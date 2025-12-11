CREATE DATABASE CINEMA;

USE cinema;

CREATE TABLE MOVIES(
	 movie_id int,
	 title VARCHAR(100),
     release_time YEAR,
     genre varchar(100),
     language varchar(60),
     duration_time int,
     rating decimal(3,1),
     director_id INT
     );
     
CREATE TABLE directors(
     name varchar(50),
     director_id INT PRIMARY KEY NOT NULL auto_increment
     );
     
     
INSERT into MOVIES (movie_id ,title,release_time,genre,language,duration_time,rating,director_id)  values
 (132,"Jalsa",2002,"romance","Telugu",120,2,241),
 (100,"pokiri",2007,"thriller","Telugu",120,3,101)
 ;
 
 INSERT INTO directors(name) values
 ("rajamoli"),
 ("purijaganadh")
 ;
 
 select rating,genre from MOVIES
 where rating between 2 and 3;
 