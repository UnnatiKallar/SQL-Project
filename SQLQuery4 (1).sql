use library_management_system;
create table students (studentId int , student_name varchar(30), surname varchar(30), 
birthdate date, gender char(1) , class varchar(30), point int );
create table borrows(borrowId int, studentId int, bookId int , 
takenDate date, broughtDate date);
create table books (bookId int , book_name varchar(30),  bookpagecount int, point int , 
authorId int , typeId int);
 create table authors (authorId int ,  author_name varchar(30), surname varchar(30)); 
   create table book_types(typeId int,typename varchar(30));


   INSERT INTO students (studentId, student_name, surname, 
birthdate, gender, class, point) VALUES 
(1, 'John', 'Doe', '2005-01-15', 'M', '10A', 85), 
(2, 'Jane', 'Smith', '2006-03-22', 'F', '10B', 90), 
(3, 'Alice', 'Johnson', '2005-07-12', 'F', '10A', 88), 
(4, 'Bob', 'Brown', '2006-11-30', 'M', '10C', 76), 
(5, 'Charlie', 'Davis', '2005-05-05', 'M', '10B', 92), 
(6, 'Diana', 'Miller', '2006-06-25', 'F', '10C', 81), 
(7, 'Eve', 'Wilson', '2005-09-18', 'F', '10A', 87), 
(8, 'Frank', 'Moore', '2006-12-02', 'M', '10B', 80), 
(9, 'Grace', 'Taylor', '2005-04-17', 'F', '10C', 83), 
(10, 'Hank', 'Anderson', '2006-10-20', 'M', '10A', 78); 
/*Example 1:  List all the records in the student 
table*/
select*from students;

INSERT INTO borrows (borrowId, studentId, bookId, 
takenDate, broughtDate) VALUES 
(1, 1, 3, '2024-01-10', '2024-01-20'), 
(2, 2, 5, '2024-01-12', '2024-01-22'), 
(3, 3, 7, '2024-01-15', '2024-01-25'), 
(4, 4, 2, '2024-01-18', '2024-01-28'), 
(5, 5, 1, '2024-01-20', '2024-01-30'), 
(6, 6, 4, '2024-01-22', '2024-02-01'), 
(7, 7, 6, '2024-01-24', '2024-02-03'), 
(8, 8, 8, '2024-01-26', '2024-02-05'), 
(9, 9, 10, '2024-01-28', '2024-02-07'), 
(10, 10, 9, '2024-01-30', '2024-02-09'); 
select* from borrows;

INSERT INTO books (bookId, book_name, bookpagecount, point, 
authorId, typeId) VALUES 
(1, 'The Great Gatsby', 180, 95, 1, 1), 
(2, 'To Kill a Mockingbird', 281, 90, 2, 2), 
(3, '1984', 328, 88, 3, 3), 
(4, 'Pride and Prejudice', 279, 93, 4, 4), 
(5, 'The Catcher in the Rye', 214, 85, 5, 1), 
(6, 'The Hobbit', 310, 91, 6, 2), 
(7, 'Moby-Dick', 635, 80, 7, 3), 
(8, 'War and Peace', 1225, 92, 8, 4), 
(9, 'Ulysses', 730, 89, 9, 1), 
(10, 'The Odyssey', 541, 87, 10, 2);

select* from books;

INSERT INTO authors (authorId, author_name, surname) VALUES 
(1, 'F. Scott', 'Fitzgerald'), 
(2, 'Harper', 'Lee'), 
(3, 'George', 'Orwell'), 
(4, 'Jane', 'Austen'), 
(5, 'J.D.', 'Salinger'), 
(6, 'J.R.R.', 'Tolkien'), 
(7, 'Herman', 'Melville'), 
(8, 'Leo', 'Tolstoy'), 
(9, 'James', 'Joyce'), 
(10, 'Homer', '');

select* from authors;


INSERT INTO  book_types (typeId, typename) VALUES 
(1, 'Fiction'), 
(2, 'Classic'), 
(3, 'Dystopian'), 
(4, 'Literature'), 
(5, 'Fantasy'), 
(6, 'Adventure'), 
(7, 'Historical Fiction'), 
(8, 'Science Fiction'), 
(9, 'Mythology'), 
(10, 'Philosophy'); 

select*from book_types;
/*Example 2: List the name surname and class of 
the student in the student table */
select student_name,surname,class  from students;


/*Example 3: List the gender Female (F) records in 
the student table */

select  studentid,student_name,gender from students
where gender= 'F';
select* from students where gender ='F';


/*Example 4 : List the names of each class in the 
way of being seen once in the student table */
 select distinct class
 from students;

/* Example 5: List the students with Female gender 
and the class 10Math in the student table*/
 select *from students
 where gender= 'F' and class='10A';

/* Example 6: List the names, surnames and classes 
of the students in the class 10Math or 10Sci in 
the student table */

select student_name,surname,class from students
where class in( '10A' ,'10B');

/*Example 7: List the students name surname and 
school number in the student table */

select studentid,student_name,surname from students ;


/*Example 8: List the students name and surname by 
combining them as name surname in the student 
table*/
select student_name +' '+ surname  as full_name from students;

/*example 9: List the students with the names 
starting with “A” letter in the student table*/
select student_name from students where student_name like'a%';

/*Example 10: List the book names and pages count 
with number of pages between 50 and 200 in the 
book table*/
select book_name ,bookpagecount from books where bookpagecount BETWEEN 50 AND 200;


/*Example 11: List the students with names Emma 
Sophia and Robert in the student table */
SELECT * from students
where student_name in('Eve',
'Hank','Grace');
/*8Example 12: List the students with names 
starting with A D and K in the student table */
select student_name from students where student_name like'a%'
or  student_name  like'd%'
or  student_name like 'k%';
/*Example 13: List the names surnames classes and 
genders of males in 9Math or females in 9His in 
the student table  the given question is wrong*/
select * from students
where (gender='M' and class ='10A')
or (gender='F' and class ='10B');

/*Example 14: List the males whose classes are 
10Math or 10Bio*/
select * from students
where class in('10A' ,'10B');

/*Example 15: List the students with birth year 
1989 in the student table */
 select * from students
 where  year(birthdate) =1989;

 /*Example 16: List the female students with  
student numbers between 30 and 50 */
 select * from students
 where (gender='F' and studentId between 3 and 5);

 /*Example 17: List the students according to their 
names */
select * from students order by  student_name;

/*Example 18: List the students by names for those 
with same names. List them by their surnames */
select * from students order by student_name,surname;

/*Example 19: List the students in 10Math by 
decreasing school numbers */
select * from students 
where class= '10A'
order by  studentid desc;

/*Example 20: List the first 10 records in the 
student chart */
select  top 10  * from students;

/*Example 21: List the first 10 records name 
surname and date of birth information in the 
student table */


SELECT TOP 10  student_name, surname, birthdate
FROM students;

/*Example 22: List the book with the most page 
number */
 select top 1  * from books order by bookpagecount;

/* Example 23: List the youngest student in the 
student table 1*/

select top 1* from students order by birthdate desc;

/*Example 24: List the oldest student in the 
10Math class*/

select top 1* from students where class ='10A' order by birthdate;

/*Example 25: List the books with the second 
letter N */
select * from books
where book_name like'_N%';

/*Example 26: List the students by grouping 
according to their classes */
select class ,count(*) as total_students from students
group by class;

/*Example 27: List the students to be different in 
each questioning randomly*/

select * from students
order by NEWID();

/*Example 28: Pick a random student from student 
table */
select  top 1* from students
order by NEWID();

/*Example 29: Bring some random student’s name , 
surname and number from class 10Math*/

select  top 1* from students
where class ='10A'
order by NEWID();

/*Example 30: Add the writer named Smith Allen to 
the authors table */
select* from authors;
insert into authors( author_name,surname)
values( 'smith','allen'  )  ;


/*Example 31: Add the genre of  biography to the 
genre table */
/* this table doesnot exist in assessment*/

/*Example 32: Add 10Math Class male named Thomas 
Nelson , 9Bio class female named Sally Allen and 
11His Class female named Linda Sandra in one 
question*/ 
   INSERT INTO students (studentId, student_name, surname, 
birthdate, gender, class, point) VALUES 
(11, 'thomas', 'nelson', '2006-01-15', 'M', '10A', 85),
(12, 'sally', 'allen', '2006-03-17', 'F', '10B', 89),
(13, 'linda', 'sandra', '2006-03-20', 'F', '10A', 80);
 select* from students;
 select*from authors;
 /*Example 33: Add a random student in the students 
chart to the writers chart as an authors */
INSERT INTO authors (author_name, surname)
SELECT TOP 1 student_name, surname
FROM students
ORDER BY NEWID();

/*Example 34: Add students with student numbers 
between 10 and 30 as authors*/ 

insert into authors(author_name,surname) 
select student_name,surname from students
where studentId between 1 and 3;
/*Example 35: Add the writer named Cindy Brown and 
make him write his writer number (Note: The last 
increased rate in automatic enhancing is hold in  
@@IDENTITY factor)*/

INSERT INTO authors (.authorid,author_name, surname)
VALUES (11,'Cindy', 'Brown');

/*Example 36: Change the class of the student 
whose school number is 3 from 10Bio to 10His */
update students
set class ='10C'
where studentId=3;
/*Example 37: Transfer all the students in 9Math 
Class to 10Math Class*/
update students set class='10Math' where 
class='10B'
/*Example 38: Increase all of the students’ score 
by 5 points */
update students
set point= point+5;

/*Example 39: Delete the author #25 */
delete from authors
where authorId =25;
/*Example 40: List the students whose birth dates 
are null */
select * from students
where birthdate is null;
/*Example 41: List the name ,surname and the dates 
of received books of the student */
SELECT s.student_name, s.surname, b.takenDate
FROM students s
JOIN borrows b ON s.studentId = b.studentId;