create database Library
use Library
create table libmgmt(
bookid int,
bookname varchar(50),
authorname varchar(20),
published_date date,
price decimal(10,2),
shelfno int,
language varchar(20),
category varchar(20),
avail_status varchar(5),
edition int
)
select * from libmgmt
drop table libmgmt
drop database libmgmt

--Alter commands--
alter table libmgmt change edition issusedDate date
alter table libmgmt add column return_date date
alter table libmgmt drop column shelfno

insert into libmgmt (bookid,bookname,authorname) values (101,"wings","G.paul")
insert into libmgmt (bookid,bookname,authorname) values (102,"wjnjs","G.pauffl"),(103,"kihh","henry")

insert into libmgmt values (104,"hellos","fredrich","1990-05-05",123.67,50,"english","fiction","yes",2)
insert into libmgmt values (105,"firefly","George","1999-11-05",1666.67,100,"French","Motival","yes",1)
update libmgmt set avail_status="no" where bookid=101
update libmgmt set published_date="1888-11-12" where bookid=102

delete from libmgmt where bookid=103
truncate table libmgmt
alter table libmgmt add column currenttimedate timestamp



CREATE TABLE employees (
    id INT,
    name VARCHAR(50),
    salary INT,
    department VARCHAR(50),
    city VARCHAR(50),
    join_date DATE
);
INSERT INTO employees VALUES
(1, 'Arun', 50000, 'IT', 'Chennai', '2019-01-10'),
(2, 'Bala', 60000, 'HR', 'Madurai', '2021-03-15'),
(3, 'Cathy', 70000, 'IT', 'Chennai', '2018-07-23'),
(4, 'David', 40000, 'Sales', 'Coimbatore', '2022-06-01'),
(5, 'Eva', 80000, 'HR', 'Chennai', '2017-11-11'),
(6, 'Frank', 30000, 'Sales', 'Madurai', '2023-01-20'),
(7, 'Grace', 90000, 'IT', 'Chennai', '2016-09-09'),
(8, 'Helen', 55000, 'HR', 'Coimbatore', '2020-12-12'),
(9, 'Ishaan', 60000, 'Sales', 'Chennai', '2021-08-08'),
(10, 'John', 45000, 'IT', 'Madurai', '2019-05-05');


-- Increase salary by 2000 for employees in Chennai and salary < 60000
update employees set salary=2000 where city="Chennai" and salary < 60000

-- Increase salary by 10% for IT employees
update employees set salary= salary + (salary * 0.10)  where department="IT"

-- Delete employees with salary < 35000
delete from employees where salary < 35000

-- Delete employees who joined after 2022
delete from employees where year(join_date) > 2022

-- DQL (SELECT)
select id,name,salary from employees
select * from employees where id in (2,4,6,8)
select * from employees where salary < 50000 and city="Coimbatore"  -- both condition must be true
select * from employees where salary > 50000 or city="Coimbatore"   -- any one contion becomes true (retrieve both the results)
select * from employees where  not salary < 50000 and join_date <2022
select * from employees where  not salary > 50000 and join_date <2022
select * from employees where  not salary < 50000 or join_date <2022
select * from employees where  not (salary < 50000 and id=2)
select * from employees where  not (salary < 50000 or id=2)

-- limit
select * from employees  limit 6
select city from employees  limit 6

-- offset
select * from employees limit 3 offset 4     -- offset working with only limit 

-- like
select * from employees  where city like "c%"
select * from employees  where city like "%e"
select * from employees  where city like "c%a%i"
select * from employees  where city like "c_e%"
select * from employees  where department like "h_"
select * from employees  where city like "_t"

-- between and
select * from employees  where  salary between 50000 and 80000
select salary from employees  where salary  between 50000 and 80000

-- orderby
select * from employees order by salary desc
select * from employees order by salary 

-- distinct
select distinct salary from employees 
 select distinct * from employees 
 
 -- TASK
 select * from employees where salary between 40000 and 70000
 select * from employees where year(join_date) between 2019 and 2021
 select name from employees where name like "%a"
 select distinct department from employees
 select join_date from employees order by join_date desc
 
 -- Aggregate functions
 -- max
 select max(salary) from employees;
select min(salary) from employees;
select count(*) from employees       -- with null values
select count(salary) from employees  -- without null values
select count(name) from employees
select sum(salary) from employees
select avg(salary) from employees


-- Group by
select count(id),salary from employees group by salary
select count(id) as Total ,salary from employees group by salary

-- having
select count(id) as Total ,salary from employees group by salary having count(id) > 2

-- TASK
-- Average salary per city
select avg(salary) from employees group by city

-- departments where total salary > 150000
select sum(salary),department from employees group by department having sum(salary) > 150000

-- total salary per department
select sum(salary),department from employees group by department

-- count employes in each department
select count(*)department from employees group by department

-- departments with more than 2 employees
 select count(*)department from employees group by department having count(*) > 2
 
 -- get top 2 departments with highest average salary
 select avg(salary),department from employees group by department order by avg(salary) desc limit 2
 
 -- find department with highest total salary
  select sum(salary),department from employees group by department order by sum(salary) desc limit 1

-- find duplicate cities (count>1)
select count(*),city from employees group by city having count(*)>1

-- find departments where max salary >70000
 select max(salary),department from employees group by department having max(salary)>70000


-- Constraints
-- salary table
create table salary(
sid int primary key auto_increment,
srange int)
insert into salary(srange) values (40000),(50000),(60000)
select * from salary

-- Department table
create table depart(
did int primary key auto_increment,
dname varchar(10))
insert into depart(dname) values ("hr"),("it"),("testing")
select * from depart

-- Employee table
create table emp(
emp_id int primary key auto_increment,
empname varchar(20),
sid int,
departid int,foreign key (sid) references salary(sid),foreign key (departid) references depart(did))auto_increment=10
insert into emp(empname,sid,departid) values ("alice",2,3),("bob",1,2),("candy",3,2),("priya",1,3),("banu",3,1),("viji",2,2),
("vijay",1,1),("ajith",2,2),("dhanush",3,3),("surya",2,3)
select * from emp
drop table emp


-- Employee details table
create table empdetails(
sno int primary key auto_increment,regid int,ename varchar(20),age int not null,phoneno varchar(20),
place varchar(20),foreign key(regid) references emp(emp_id)
)
insert into empdetails(regid,ename,age,phoneno,place) values (10,"alice",20,"234544355","chennai"),(11,"bob",20,"2345424355","coimbatore"),
(12,"candy",22,"23458775","salem"),(13,"priya",30,"9084544355","Trichy"),(14,"banu",21,"908764355","chennai"),
(15,"viji",31,"90896355","chennai"),(16,"vijay",21,"808764355","salem"),(17,"ajith",40,"908764425","bombay"),
(18,"dhanush",21,"9087432355","kerala"),(19,"surya",28,"906784355","bangalore")
select * from empdetails


-- Joins-- 
-- inner join
select a.emp_id,a.empname,b.regid,b.age,b.phoneno,b.place 
from emp as a 
inner join  empdetails as b on a.emp_id=b.regidemployeesemployees

-- right join
select a.emp_id,a.empname,b.regid,b.age,b.phoneno,b.place 
from emp as a 
right join  empdetails as b on a.emp_id=b.regid

-- left
select a.emp_id,a.empname,b.regid,b.age,b.phoneno,b.place 
from emp as a 
left join  empdetails as b on a.emp_id=b.regid

-- union
select a.emp_id,a.empname,b.regid,b.age,b.phoneno,b.place from emp as a right join  empdetails as b on a.emp_id=b.regid
union
select a.emp_id,a.empname,b.regid,b.age,b.phoneno,b.place from emp as a left join  empdetails as b on a.emp_id=b.regid

-- union
select a.emp_id,a.empname,b.regid,b.age,b.phoneno,b.place from emp as a right join  empdetails as b on a.emp_id=b.regid
union all
select a.emp_id,a.empname,b.regid,b.age,b.phoneno,b.place from emp as a left join  empdetails as b on a.emp_id=b.regid


select a.emp_id,a.empname,b.regid,b.age,b.phoneno,b.place 
from emp as a 
left join  empdetails as b on a.emp_id=b.regid where a.salary>400000

select a.emp_id,a.empname,b.regid,b.age,b.phoneno,b.place,c.srange,d.dname 
from emp as a 
inner join empdetails b on a.emp_id=b.regid
inner join salary as c on a.sid=c.sid
inner join depart as d on a.departid=d.did 
where c.srange >40000 and d.dname="testing" 


-- task
CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    age INT,
    city VARCHAR(50)
);
INSERT INTO students (name, age, city) VALUES
('Arun', 20, 'Chennai'),
('Bala', 22, 'Madurai'),
('Charan', 21, 'Chennai'),
('Divya', 23, 'Coimbatore'),
('Eswar', 24, 'Salem');

CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(50),
    department VARCHAR(50),
    fees DECIMAL(10,2)
);
INSERT INTO courses (course_name, department, fees) VALUES
('Full Stack', 'IT', 50000),
('Data Science', 'IT', 60000),
('Mechanical Design', 'Mechanical', 40000),
('Civil Planning', 'Civil', 35000);
select * from courses

CREATE TABLE enrollments (
    enroll_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enroll_date DATE,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);
INSERT INTO enrollments (student_id, course_id, enroll_date) VALUES
(1,1,'2024-01-10'),
(2,2,'2024-02-12'),
(3,1,'2024-03-15'),
(4,3,'2024-01-20'),
(5,4,'2024-04-01');


CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    amount_paid DECIMAL(10,2),
    payment_date DATE,
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);
INSERT INTO payments (student_id, amount_paid, payment_date) VALUES
(1,50000,'2024-01-15'),
(2,30000,'2024-02-20'),
(3,50000,'2024-03-20'),
(4,40000,'2024-01-25'),
(5,20000,'2024-04-05');

-- Show student name with course name
select a.name,b.course_name 
from students as a 
inner join enrollments as e on a.student_id=e.student_id
inner join courses as b on e.course_id=b.course_id

-- Students who paid more than 40000
select a.name,b.amount_paid 
from students as a 
inner join payments as b on a.student_id=b.student_id where b.amount_paid>40000

-- Total amount paid by each student
select a.name,sum(b.amount_paid) 
from students as a 
inner join payments as b on a.student_id=b.student_id group by a.student_id,a.name


-- Show all students even if not enrolled
select a.name,b.course_name 
from students as a 
left join enrollments as e on a.student_id=e.student_id
left join courses as b on e.course_id=b.course_id

-- Show student name, course name, course fees, amount paid, and balance
select a.name,b.course_name,b.fees,c.amount_paid
from students as a 
join enrollments as e on a.student_id=e.student_id
 join courses as b on e.course_id=b.course_id
inner join payments as c on a.student_id=c.student_id

-- Find students enrolled in more than 1 course
select a.name,count(e.course_id)
from students as a
join enrollments as e on a.student_id=e.student_id
group by a.student_id,a.name having count(e.course_id) > 1

-- Students from Chennai AND paid more than 30000
select a.name,a.city,p.amount_paid
from students as a
join payments p on a.student_id=p.student_id
where a.city = "Chennai" and p.amount_paid > 30000

-- Department-wise Total Revenue
select a.department,sum(c.amount_paid) 
from courses as a
join enrollments as b on a.course_id=b.course_id
join payments as c on b.student_id=c.student_id group by a.department


-- Find Students Who Paid Less Than Course Fees
select a.name,c.amount_paid,d.course_name,d.fees
from students as a
join enrollments as b on a.student_id=b.student_id
join payments as c on a.student_id=c.student_id
join courses as d on b.course_id=d.course_id where c.amount_paid < d.fees


-- Show student name, course name, course fees, amount paid, and balance
select a.name,c.course_name,c.fees,d.amount_paid,(c.fees-d.amount_paid) as balace
from students as a
join enrollments as b on a.student_id=b.student_id
join courses as c on b.course_id = c.course_id
join payments as d on a.student_id=d.student_id




CREATE TABLE employees (
    id INT,
    name VARCHAR(50),
    salary INT,
    department VARCHAR(50),
    city VARCHAR(50),
    join_date DATE
);
INSERT INTO employees VALUES
(1, 'Arun', 50000, 'IT', 'Chennai', '2019-01-10'),
(2, 'Bala', 60000, 'HR', 'Madurai', '2021-03-15'),
(3, 'Cathy', 70000, 'IT', 'Chennai', '2018-07-23'),
(4, 'David', 40000, 'Sales', 'Coimbatore', '2022-06-01'),
(5, 'Eva', 80000, 'HR', 'Chennai', '2017-11-11'),
(6, 'Frank', 30000, 'Sales', 'Madurai', '2023-01-20'),
(7, 'Grace', 90000, 'IT', 'Chennai', '2016-09-09'),
(8, 'Helen', 55000, 'HR', 'Coimbatore', '2020-12-12'),
(9, 'Ishaan', 60000, 'Sales', 'Chennai', '2021-08-08'),
(10, 'John', 45000, 'IT', 'Madurai', '2019-05-05');
select * from employees
delete city from employees where id=4
insert into employees 
insert into employees(id,name,department,city,join_date) values (11,"firefly","it","French","2019-02-10")

-- is null,is not null
select * from employees where salary is null
select * from employees where salary is not null

-- if null
select id,city,ifnull(salary,1000) as temp from employees

-- view
create view demo as select * from employees where salary is null
select * from demo

select * from Metadata_Participants


-- joins task
CREATE TABLE Movies (
    movie_id INT PRIMARY KEY,
    title VARCHAR(100),
    genre VARCHAR(50),
    duration INT,
    language VARCHAR(30),
    release_date DATE
);
INSERT INTO Movies VALUES
(1,'Leo','Action',160,'Tamil','2023-10-19'),
(2,'Jailer','Action',150,'Tamil','2023-08-10'),
(3,'Avengers Endgame','Action',180,'English','2019-04-26'),
(4,'KGF 2','Action',170,'Kannada','2022-04-14'),
(5,'Master','Action',155,'Tamil','2021-01-13'),
(6,'Vikram','Action',165,'Tamil','2022-06-03'),
(7,'Pushpa','Action',175,'Telugu','2021-12-17'),
(8,'RRR','Action',182,'Telugu','2022-03-25'),
(9,'Doctor Strange','Fantasy',130,'English','2022-05-06'),
(10,'Spider-Man No Way Home','Action',148,'English','2021-12-17'),
(11,'Interstellar','Sci-Fi',169,'English','2014-11-07'),
(12,'Inception','Sci-Fi',148,'English','2010-07-16'),
(13,'Bahubali 2','Historical',170,'Telugu','2017-04-28'),
(14,'Sivaji','Drama',185,'Tamil','2007-06-15'),
(15,'Enthiran','Sci-Fi',177,'Tamil','2010-10-01'),
(16,'Kaithi','Action',145,'Tamil','2019-10-25'),
(17,'Don','Comedy',140,'Tamil','2022-05-13'),
(18,'Love Today','Romance',150,'Tamil','2022-11-04'),
(19,'96','Romance',158,'Tamil','2018-10-04'),
(20,'Thuppakki','Action',165,'Tamil','2012-11-13');

CREATE TABLE Theaters (
    theater_id INT PRIMARY KEY,
    name VARCHAR(100),
    location VARCHAR(100)
);
INSERT INTO Theaters VALUES
(1,'PVR Cinemas','Chennai'),
(2,'INOX','Chennai'),
(3,'AGS Cinemas','Chennai'),
(4,'Rohini Theatre','Chennai'),
(5,'Escape Cinemas','Chennai'),
(6,'SPI Palazzo','Chennai'),
(7,'Sathyam Cinemas','Chennai'),
(8,'Kamala Theatre','Chennai'),
(9,'Udhayam Theatre','Chennai'),
(10,'Vettri Theatre','Chennai');

CREATE TABLE Screens (
    screen_id INT PRIMARY KEY,
    theater_id INT,
    screen_name VARCHAR(50),
    total_seats INT,
    FOREIGN KEY (theater_id) REFERENCES Theaters(theater_id)
);
INSERT INTO Screens VALUES
(1,1,'Screen 1',100),(2,1,'Screen 2',120),
(3,2,'Screen 1',90),(4,2,'Screen 2',110),
(5,3,'Screen 1',150),(6,3,'Screen 2',130),
(7,4,'Screen 1',80),(8,4,'Screen 2',70),
(9,5,'Screen 1',140),(10,5,'Screen 2',100),
(11,6,'Screen 1',120),(12,6,'Screen 2',90),
(13,7,'Screen 1',160),(14,7,'Screen 2',150),
(15,8,'Screen 1',100),(16,8,'Screen 2',90),
(17,9,'Screen 1',110),(18,9,'Screen 2',95),
(19,10,'Screen 1',105),(20,10,'Screen 2',85);

CREATE TABLE Shows (
    show_id INT PRIMARY KEY,
    movie_id INT,
    screen_id INT,
    show_time DATETIME,
    price DECIMAL(10,2),
    FOREIGN KEY (movie_id) REFERENCES Movies(movie_id),
    FOREIGN KEY (screen_id) REFERENCES Screens(screen_id)
);
INSERT INTO Shows VALUES
(1,1,1,'2026-05-05 10:00:00',150),
(2,2,2,'2026-05-05 13:00:00',180),
(3,3,3,'2026-05-05 16:00:00',200),
(4,4,4,'2026-05-05 19:00:00',220),
(5,5,5,'2026-05-06 11:00:00',160),
(6,6,6,'2026-05-06 14:00:00',170),
(7,7,7,'2026-05-06 17:00:00',180),
(8,8,8,'2026-05-06 20:00:00',190),
(9,9,9,'2026-05-07 10:30:00',210),
(10,10,10,'2026-05-07 13:30:00',220),
(11,11,11,'2026-05-07 16:30:00',200),
(12,12,12,'2026-05-07 19:30:00',210),
(13,13,13,'2026-05-08 10:00:00',230),
(14,14,14,'2026-05-08 13:00:00',180),
(15,15,15,'2026-05-08 16:00:00',200),
(16,16,16,'2026-05-08 19:00:00',170),
(17,17,17,'2026-05-09 11:00:00',160),
(18,18,18,'2026-05-09 14:00:00',150),
(19,19,19,'2026-05-09 17:00:00',140),
(20,20,20,'2026-05-09 20:00:00',180),
(21,1,2,'2026-05-10 10:00:00',150),
(22,2,3,'2026-05-10 13:00:00',180),
(23,3,4,'2026-05-10 16:00:00',200),
(24,4,5,'2026-05-10 19:00:00',220),
(25,5,6,'2026-05-10 22:00:00',160);

CREATE TABLE Seats (
    seat_id INT PRIMARY KEY,
    screen_id INT,
    seat_number VARCHAR(10),
    seat_type VARCHAR(20),
    FOREIGN KEY (screen_id) REFERENCES Screens(screen_id)
);
INSERT INTO Seats VALUES
(1,1,'A1','Gold'),(2,1,'A2','Gold'),(3,1,'A3','Silver'),
(4,2,'A1','Gold'),(5,2,'A2','Silver'),(6,2,'A3','Silver'),
(7,3,'B1','Gold'),(8,3,'B2','Gold'),(9,3,'B3','Silver'),
(10,4,'C1','Gold'),(11,4,'C2','Silver'),(12,4,'C3','Silver'),
(13,5,'D1','Platinum'),(14,5,'D2','Gold'),(15,5,'D3','Silver'),
(16,6,'E1','Gold'),(17,6,'E2','Silver'),(18,6,'E3','Silver'),
(19,7,'F1','Gold'),(20,7,'F2','Gold'),(21,7,'F3','Silver'),
(22,8,'G1','Gold'),(23,8,'G2','Silver'),(24,8,'G3','Silver'),
(25,9,'H1','Gold'),(26,9,'H2','Silver'),(27,9,'H3','Silver'),
(28,10,'I1','Gold'),(29,10,'I2','Silver'),(30,10,'I3','Silver');

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    user_name VARCHAR(100),
    show_id INT,
    seat_id INT,
    booking_date DATETIME,
    status VARCHAR(20),
    FOREIGN KEY (show_id) REFERENCES Shows(show_id),
    FOREIGN KEY (seat_id) REFERENCES Seats(seat_id)
);
INSERT INTO Bookings VALUES
(1,'Durga',1,1,'2026-05-01','Confirmed'),
(2,'Ravi',2,4,'2026-05-01','Confirmed'),
(3,'Kumar',3,7,'2026-05-02','Cancelled'),
(4,'Anu',4,10,'2026-05-02','Confirmed'),
(5,'Priya',5,13,'2026-05-03','Pending'),
(6,'Arun',6,16,'2026-05-03','Confirmed'),
(7,'Meena',7,19,'2026-05-03','Confirmed'),
(8,'Karthik',8,22,'2026-05-04','Confirmed'),
(9,'Divya',9,25,'2026-05-04','Cancelled'),
(10,'Siva',10,28,'2026-05-04','Confirmed'),
(11,'Ramesh',11,2,'2026-05-05','Confirmed'),
(12,'Vijay',12,5,'2026-05-05','Confirmed'),
(13,'Ajith',13,8,'2026-05-05','Confirmed'),
(14,'Surya',14,11,'2026-05-05','Pending'),
(15,'Nisha',15,14,'2026-05-06','Confirmed'),
(16,'Keerthi',16,17,'2026-05-06','Confirmed'),
(17,'Rahul',17,20,'2026-05-06','Cancelled'),
(18,'Sneha',18,23,'2026-05-06','Confirmed'),
(19,'Deepak',19,26,'2026-05-07','Confirmed'),
(20,'Harish',20,29,'2026-05-07','Confirmed'),
(21,'Gopi',21,3,'2026-05-07','Pending'),
(22,'Mani',22,6,'2026-05-07','Confirmed'),
(23,'Bala',23,9,'2026-05-08','Confirmed'),
(24,'Raja',24,12,'2026-05-08','Confirmed'),
(25,'Senthil',25,15,'2026-05-08','Confirmed');

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    booking_id INT,
    amount DECIMAL(10,2),
    payment_status VARCHAR(20),
    payment_method VARCHAR(20),
    FOREIGN KEY (booking_id) REFERENCES Bookings(booking_id)
);
INSERT INTO Payments VALUES
(1,1,150,'Success','UPI'),
(2,2,180,'Success','Card'),
(3,3,200,'Failed','UPI'),
(4,4,220,'Success','NetBanking'),
(5,5,160,'Pending','UPI'),
(6,6,170,'Success','Card'),
(7,7,180,'Success','UPI'),
(8,8,190,'Success','Card'),
(9,9,210,'Failed','UPI'),
(10,10,220,'Success','NetBanking'),
(11,11,150,'Success','UPI'),
(12,12,180,'Success','Card'),
(13,13,230,'Success','UPI'),
(14,14,180,'Pending','Card'),
(15,15,200,'Success','UPI'),
(16,16,170,'Success','Card'),
(17,17,160,'Failed','UPI'),
(18,18,150,'Success','UPI'),
(19,19,140,'Success','Card'),
(20,20,180,'Success','UPI'),
(21,21,150,'Pending','UPI'),
(22,22,180,'Success','Card'),
(23,23,200,'Success','UPI'),
(24,24,220,'Success','NetBanking'),
(25,25,160,'Success','UPI');


-- Same seat should NOT be booked twice
select a.booking_id,a.show_id,a.seat_id,b.booking_id
from Bookings as a 
join Bookings as b on a.show_id=b.show_id and a.seat_id=b.seat_id and a.booking_id <> b.booking_id
 
 -- Get Available Seats
 select a.seat_id,a.seat_number,a.seat_type 
 from Seats as a 
 join Shows as b on a.screen_id=b.screen_id
 left join Bookings as c on a.seat_id=c.seat_id 
 and b.show_id=c.show_id where b.show_id=1 and c.booking_id is null ;

-- Total Revenue per Movie
select a.title,sum(d.amount) as total_revenue
from Movies a
join Shows b on a.movie_id = b.movie_id
join Bookings c on b.show_id = c.show_id
join Payments d on c.booking_id = d.booking_id
group by a.movie_id, a.title

-- Top Booked Movie
select m.title,m.movie_id,count(b.booking_id) as total_book
from Movies as m
join Shows as s on m.movie_id=s.movie_id
join Bookings as b on b.show_id=s.show_id group by m.title,m.movie_id order by total_book desc limit 1; 

-- Cancel Booking Logic
-- Scenario:
-- User A selects seat A1 → lock for 5 minutes
-- User B tries same seat → should see "Already selected"
select a.seat_id,a.seat_number,b.booking_id
from Seats as a
join Bookings as b on a.seat_id=b.seat_id
where a.seat_number="A1" and b.status="Already Selected"

-- Scenario:
-- User filters by language, timing, theater
select  a.title,a.language,b.show_time,d.name as theater_name
from Movies a
join Shows b on a.movie_id = b.movie_id
join Screens c on b.screen_id = c.screen_id
join Theaters d on c.theater_id = d.theater_id
where a.language = 'Tamil'and b.show_time = '2026-05-05 10:00:00'and d.name = 'PVR Cinemas'


-- Find trending movie
select a.title,count(c.booking_id) AS total_bookings
from Movies a
join Shows b
on a.movie_id = a.movie_id
join Bookings c
on b.show_id = c.show_id group by a.movie_id, a.title order by total_bookings desc limit 1

-- if and case
CREATE TABLE employees (
    id INT,
    name VARCHAR(50),
    salary INT,
    department VARCHAR(50),
    city VARCHAR(50),
    join_date DATE
);
INSERT INTO employees VALUES
(1, 'Arun', 50000, 'IT', 'Chennai', '2019-01-10'),
(2, 'Bala', 60000, 'HR', 'Madurai', '2021-03-15'),
(3, 'Cathy', 70000, 'IT', 'Chennai', '2018-07-23'),
(4, 'David', 40000, 'Sales', 'Coimbatore', '2022-06-01'),
(5, 'Eva', 80000, 'HR', 'Chennai', '2017-11-11'),
(6, 'Frank', 30000, 'Sales', 'Madurai', '2023-01-20'),
(7, 'Grace', 90000, 'IT', 'Chennai', '2016-09-09'),
(8, 'Helen', 55000, 'HR', 'Coimbatore', '2020-12-12'),
(9, 'Ishaan', 60000, 'Sales', 'Chennai', '2021-08-08'),
(10, 'John', 45000, 'IT', 'Madurai', '2019-05-05');
select * from employees

-- if condition
select id,name,department, 
if(salary>50000,"above","below") as result from employees
select id,name,department, join_date,
if(join_date > "2020-01-01","above","below") as result from employees
select id,name,department, join_date,
if(department = "IT","equal","not equal") as result from employees

-- case
select id,name,department, 
case
when salary=50000 then "equal"
when salary> 50000 then "above"
else "low"
end as result from employees

-- sub query
CREATE TABLE Empo (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(20)
);
INSERT INTO Empo VALUES
(101,'Arun','IT'),
(102,'Priya','HR'),
(103,'Karthik','IT'),
(104,'Meena','Finance'),
(105,'Rahul','IT'),
(106,'Divya','HR'),
(107,'Suresh','Finance'),
(108,'Anitha','IT');

CREATE TABLE Salary (
    emp_id INT,
    salary INT
);
INSERT INTO Salary VALUES
(101,50000),
(102,45000),
(103,70000),
(104,60000),
(105,55000),
(106,65000),
(107,80000),
(108,40000);
-- single row subquery only retrieving the single row
select * from Empo where emp_id = (select emp_id from Salary where salary=55000)

-- multi row subquery for reteriving multiple rows 
select * from Empo where emp_id >= all (select emp_id from Salary where salary>55000) -- give result both satisfies

select * from Empo where emp_id  in (select emp_id from Salary where salary>55000)

select * from Empo where emp_id >= any (select emp_id from Salary where salary>55000)  -- give all results


-- store procedure
-- automated
call mysp()
call mysp(55000)
call mysp(5,"Chennai")

-- manual -- CAPS MUST
delimiter $$
create PROCEDURE demosp(IN srange int)
BEGIN
select emp_id from Salary where salary>srange;
END $$
delimiter ;
 
 delimiter $$
create PROCEDURE osp(IN srange int)
BEGIN
select emp_id from Salary where salary>srange;
END $$
delimiter ;
 
 call osp(55000)
 
 delimiter $$
create PROCEDURE sp(IN srange int,in name varchar(19))
BEGIN
select * from Empo where department="name";
END $$
delimiter ;

-- TRIGGERS
CREATE TABLE employees (
    id INT,
    name VARCHAR(50),
    salary INT,
    department VARCHAR(50),
    city VARCHAR(50),
    join_date DATE
);
select * from employees;
create table details
(
 id INT,
 name varchar(20),
 department varchar(20),
 city varchar(10),
 phoneno varchar(10),
 age int
 )
 select * from details
 -- INSERT
 delimiter $$
 CREATE TRIGGER triggereg
 AFTER INSERT ON employees
 FOR EACH ROW
 BEGIN
  INSERT INTO details (id,name,department,city,phoneno,age) -- table2
  VALUES (new.id,new.name,new.department,new.city,null,null);
  END;
  $$
  delimiter ;
  insert into employees(id,name,salary,department,city,join_date) -- table 1
  values (11,"firefly",40000,"it","French","2019-02-10")

delimiter $$
 CREATE TRIGGER triggereg2
 AFTER INSERT ON employees
 FOR EACH ROW
 BEGIN
 insert into  details values (new.id,new.name,new.department,new.city,null,null);
  END;
  $$
  delimiter ;
  insert into employees values(1011,"buji",50000,"qa","japan","2023-11-10");
  
  -- UPDATE
  delimiter $$
  CREATE TRIGGER trigger3
  after update on employees
  for each row
  begin
  update details set department=new.department where id =new.id;
  end;
  $$
  delimiter ;
  update employees set department="Manager" where id=11
   select * from details

-- DELETE
delimiter &&
create trigger trigger4
after delete on employees
for each row
begin
delete  from details where id=old.id;   -- old keyword for delete
end;
&&
delimiter ;
delete  from employees where id=1011;

-- windows function
select * from employees
-- group by salary
-- rank,row number,dense rank
select id,name,department,city,salary,
dense_rank() over (partition by department order by salary desc) as dense
from employees;
  

