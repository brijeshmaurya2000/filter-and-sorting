create database Employees;
use Employees;
CREATE TABLE Employees
(EmpID int not null unique,
EmpName varchar (100),
Department varchar (50),
City text,
Salary int not null,
HireDate date);

insert into Employees

values
(101,"Rahul Mehta","Sales","Delhi",55000,'2020-04-12'),
(102,"Priya Sharma","HR","Mumbai",62000,'2019-09-25'),
(103,"Aman Singh","IT","Bengaluru",72000,'2021-03-10'),
(104,"Neha Patel","Sales","Delhi",48000,'2022-01-14'),
(105,"Karan Joshi", "Marketing","Pune",45000,'2018-07-22'),
(106,"Divya Nair","IT","Chennai",81000,'2019-12-11'),
(107,"Raj Kumar","HR", "Delhi",60000,'2020-05-28'),
(108,"Smran Kaur","Finance","Mumbai",58000,'2021-08-03'),
(109,"Arjun Reddy","IT","Hydrabad",70000,'2022-02-18'),
(110,"Anjli Das","Sales","Kolkata",51000,'2023-01-15');

## Question 1. Show employees working in either the "IT" or "HR" department.
select *from Employees
where Department in ("IT" , "HR");

# Question 2. Retrive employees whose department is in 'sales', 'IT', or 'Finance'.
select * from Employees
where Department ='Sales'
or Department ='IT'
or Department ='Finance';

## Question 3. Display employees whose salary is between 5000 and 70000.
select * from  Employees
where salary between 50000 and 70000;

##Question 4. List employees name whose names start with the letter "A".
select * from  Employees
where EmpName like"A%";

## Question 5. Find the employees whose contain the substring 'an'.
select * from   Employees
where EmpName like "%an%";

## Question 6. Show employees whose from Delhi or Mumbai and earn more than 55000,
select * from   Employees
where city in("Delhi","Mumbai")
and salary > 55000;
 
##Question 7. Display all employees except those from the "HR" department

select * from  Employees
where Department not in ("HR");

## Get all  Employees hired between 2019 and 2022 odred by hiredate
select * from  Employees
where HireDate between '2019-01-01' and '2022-01-01'
order by HireDate asc