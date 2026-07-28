Show databases;
CREATE DATABASE mydb;
USE mydb;
CREATE table students(
                  id INT,
                  name varchar(50),
                  age int
                  );
INSERT INTO students values(1,'Aditya',22);
SELECT * from students;


