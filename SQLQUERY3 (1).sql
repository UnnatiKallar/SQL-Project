create database my_University;
use my_University;
CREATE TABLE College_Table (
    College_ID INT PRIMARY KEY,
    College_Name VARCHAR(50),
    College_Area VARCHAR(50)
);
CREATE TABLE Department_Table (
    Department_ID INT PRIMARY KEY,
  Department_Name VARCHAR(50),
 Department_Area VARCHAR(50),
 College_ID int,
 foreign key(College_ID)REFERENCES College_Table(College_ID)
);
exec sp_rename 'Department_Table.Department_Area','Department_Facility','column'; 
select*from Department_Table;
CREATE TABLE  Professor_Table (
   Professor_ID INT PRIMARY KEY,
  Professor_Name VARCHAR(50),
Professor_Area VARCHAR(50),
Department_ID int,
 foreign key(Department_ID)REFERENCES Department_Table(Department_ID)
);
EXEC sp_rename 'Professor_Table.Professor_Area', 'Professor_Subject', 'COLUMN';
CREATE TABLE  Student_Table  (
  Student_ID INT PRIMARY KEY,
  Student_Name VARCHAR(50),
Student_Stream VARCHAR(50),
Professor_ID INT,
    FOREIGN KEY (Professor_ID) REFERENCES Professor_Table(Professor_ID)
	);

	INSERT INTO College_Table VALUES
(1,'Central College','Delhi'),
(2,'City College','Mumbai'),
(3,'Modern College','Pune'),
(4,'Creative College','Goa'),
(5,'National College','Bangalore'),
(6,'Global College','Hyderabad'),
(7,'Prime College','Chennai'),
(8,'Royal College','Kolkata'),
(9,'Sunrise College','Ahmedabad'),
(10,'Elite College','Jaipur');

INSERT INTO Department_Table VALUES
(1,'Computer Science','Lab Facility',1),
(2,'Mechanical','Workshop',2),
(3,'Civil','Survey Lab',3),
(4,'Electronics','Circuit Lab',4),
(5,'MBA','Seminar Hall',5),
(6,'Biotechnology','Research Lab',6),
(7,'Physics','Physics Lab',7),
(8,'Mathematics','Smart Class',8),
(9,'Commerce','Library',9),
(10,'Arts','Auditorium',10);


INSERT INTO Professor_Table VALUES
(1,'Anil Sharma','Data Structures',1),
(2,'Ravi Verma','Thermodynamics',2),
(3,'Suresh Patil','Structural Design',3),
(4,'Amit Joshi','Microprocessors',4),
(5,'Neha Kapoor','Marketing',5),
(6,'Priya Singh','Genetics',6),
(7,'Arjun Mehta','Quantum Physics',7),
(8,'Kiran Rao','Algebra',8),
(9,'Vikas Jain','Accounting',9),
(10,'Sneha Roy','History',10);
INSERT INTO Student_Table VALUES
(1,'Aman','B.Tech',1),
(2,'Rahul','B.Tech',2),
(3,'Anjali','B.Tech',3),
(4,'Rohan','B.Tech',4),
(5,'Akash','MBA',5),
(6,'Pooja','B.Sc',6),
(7,'Aryan','B.Sc',7),
(8,'Kavya','B.Com',8),
(9,'Aditya','B.Com',9),
(10,'Simran','BA',10);

select*from Department_Table;
select*from Student_Table;
select*from Professor_Table;
select*from College_Table;

/*Give the information of College_ID and College_name from 
College_Table */
select college_id, college_name,college_area from College_Table;

/*Show  Top 5 rows from Student table.*/
select top 5 * from Student_Table;

/*What is the name of  professor  whose ID  is 5 */
select Professor_Name from Professor_Table
where Professor_ID=5;


 /*Convert the name of the Professor into Upper case*/
 select UPPER(professor_name) from Professor_Table;

 /*Show me the names of those students whose name is start with a */
 select student_name from Student_Table
 where Student_Name like'a%';

 /*Give the name of those colleges whose end with a */
 select college_name from College_Table
 where College_Name like'%e';
 select * from College_Table;

 /*Add one Salary Column in Professor_Table */
 alter table Professor_Table
 add salary decimal(10,2);

 UPDATE Professor_Table SET salary = 50000 WHERE Professor_ID = 1;
UPDATE Professor_Table SET salary = 52000 WHERE Professor_ID = 2;
UPDATE Professor_Table SET salary = 48000 WHERE Professor_ID = 3;
UPDATE Professor_Table SET Salary = 55000 WHERE Professor_ID = 4;
UPDATE Professor_Table SET Salary = 60000 WHERE Professor_ID = 5;
UPDATE Professor_Table SET Salary = 53000 WHERE Professor_ID = 6;
UPDATE Professor_Table SET Salary = 51000 WHERE Professor_ID = 7;
UPDATE Professor_Table SET Salary = 47000 WHERE Professor_ID = 8;
UPDATE Professor_Table SET Salary = 62000 WHERE Professor_ID = 9;
UPDATE Professor_Table SET Salary = 58000 WHERE Professor_ID = 10;

select * from Professor_Table;

 alter table professor_table
drop  column salary_column ;

 /*Add one Contact Column in Student_table*/
 alter table student_table
 add contact varchar(10) ;

 UPDATE Student_Table SET contact =9876543120 WHERE Student_ID = 10;
 UPDATE Student_Table SET contact =9876543122 WHERE Student_ID = 9;
 UPDATE Student_Table SET contact =9876543123 WHERE Student_ID = 8;
 UPDATE Student_Table SET contact =9876543124 WHERE Student_ID = 7;
 UPDATE Student_Table SET contact =9876543125 WHERE Student_ID = 6;
 UPDATE Student_Table SET contact =9876543126 WHERE Student_ID = 5;
 UPDATE Student_Table SET contact =9876543127 WHERE Student_ID = 4;
 UPDATE Student_Table SET contact =9876543128 WHERE Student_ID = 3;
 UPDATE Student_Table SET contact =9876543129 WHERE Student_ID = 2;
 UPDATE Student_Table SET contact =9876543121 WHERE Student_ID = 1;
 select *from Student_Table;

 alter table student_table
 drop column contact_column;


 /*Find the total Salary of Professor */
 select sum(salary) as total_salary from Professor_Table;

 /*Show first 5 records from Students table and Professor table Combine */
SELECT TOP 5 Student_Name FROM Student_Table
UNION
SELECT TOP 5 Professor_Name FROM Professor_Table;

/*Apply Inner join on all 4 tables together(Syntax  is mandatory) */

SELECT *
FROM College_Table C
INNER JOIN Department_Table D
ON C.College_ID = D.College_ID
INNER JOIN Professor_Table P
ON D.Department_ID = P.Department_ID
INNER JOIN Student_Table S
ON P.Professor_ID = S.Professor_ID;
 
/* Show Some null values from Department table and Professor table. */
select * from Department_Table
where Department_Name is null;

/*Rename the College_Table to College_Tables_Data . */
EXEC sp_rename 'College_Table', 'College_Tables_Data1';
select*from College_Table_Data1;


CREATE PROCEDURE GetProfessor
@ProfID INT
AS
BEGIN
    SELECT *
    FROM Professor_Table
    WHERE Professor_ID = @ProfID;
END;

EXEC GetProfessor 3;