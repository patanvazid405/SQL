USE MGR;

CREATE TABLE STUDENT(
          NAME VARCHAR(100) UNIQUE, 
          REG_NO INT PRIMARY KEY,
          DEPT VARCHAR(10)
          );

CREATE TABLE MARKS( 
      SUBJECT VARCHAR(100), 
      MARKS INT UNIQUE,
      REG_NO INT,
      foreign key (REG_NO) references STUDENT(REG_NO)
      );
      

INSERT INTO STUDENT (NAME,REG_NO,DEPT) VALUES
        ("VAZID",1325,"CSE"),
        ("SHAHUL",1025,"ECE"),
         ("RIYAZ",101,"CSE");

INSERT INTO MARKS (SUBJECT,MARKS) VALUES
        ("MATHS",99),
        ("PYTHON",100),
         ("SQL",77); 
         
		
         
select* FROM STUDENT; 


CREATE TABLE EMPLOYEE(
          NAME VARCHAR(100) UNIQUE, 
          EMP_ID INT PRIMARY KEY,
          ROLE VARCHAR(10),
          SALARY BIGINT DEFAULT 20000
          );
          
INSERT INTO EMPLOYEE (NAME,EMP_ID,ROLE) VALUES
        ("VAZID",135,"WEB DEV",30000),
        ("SHAHUL",1025,"TESTER"),
         ("RIYAZ",101,"DATA",40000);          
          
          SELECT * FROM EMPLOYEE;
          
     /*CHECK CONSTARIN*/       
CREATE TABLE PRODUCT (
				NAME VARCHAR(50),	
                PRODUCT_ID INT PRIMARY KEY, 
                QUANTITY INT CHECK (QUANTITY>=0)
                );
  

INSERT INTO PRODUCT (NAME,PRODUCT_ID,QUANTITY) VALUES
				("CINTOL",102,2);
                
               
        
        
