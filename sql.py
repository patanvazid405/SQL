import mysql.connector

con = mysql.connector.connect(
    host="localhost",
    user="root",
    password="vazid123",
    database="latest"
)

mycursor = con.cursor()
mycursor.execute("select * from emp where emp_name= 'Priya'")
print(mycursor.fetchone())
