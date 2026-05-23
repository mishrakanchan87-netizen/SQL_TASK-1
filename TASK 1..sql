--1. create table

use Practice_SQL
CREATE TABLE employeees (
    emp_id INT,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    salary INT,
    exprience INT,
    city VARCHAR(50),
    project_name VARCHAR(50),
    project_status VARCHAR(50)
);

select * from employeees;

INSERT INTO employeees VALUES
(101, 'Amit','IT', 60000, 3,'Nagpur', 'Alpha', 'Completed'),
(102, 'Sneha', 'HR', 45000, 2, 'Pune', 'Beta', 'Ongoing'),
(103, 'Rahul', 'IT', 75000, 5, 'Mumbai', 'Gamma', 'Completed'),
(104, 'Priya', 'Finance', 50000, 4, 'Nagpur', 'Alpha', 'Ongoing'),
(105, 'Karan', 'IT', 80000, 6, 'Bangalore', 'Delta', 'Completed'),
(106, 'Neha', 'HR', 48000, 3, 'Pune', 'Beta', 'Completed'),
(107, 'Arjun', 'Finance', 52000, 4, 'Mumbai', 'Gamma', 'Ongoing'),
(108, 'Pooja', 'IT', 72000, 5, 'Nagpur', 'Alpha', 'Completed'),
(109, 'Riya', 'HR', 46000, 2, 'Delhi', 'Delta', 'Ongoing'),
(110, 'Mohit', 'IT', 67000, 4, 'Pune', 'Beta', 'Completed'),
(111, 'Anjali', 'Finance', 53000, 3, 'Nagpur', 'Gamma', 'Completed'),
(112, 'Vikram', 'IT', 78000, 6, 'Mumbai', 'Delta', 'Ongoing');

select * from employeees;

 --2. 
 update employeees
 set salary= 70000 
 where emp_id=101 ;

 select * from employeees;

 --3.
  update employeees
 set project_status= 'completed '
 where emp_id=102 ;

  select * from employeees;

  --4.
  delete from employeees
  where emp_id = 109;

  select * from employeees;

  --5. 
  select 
  emp_id, emp_name,salary from employeees
  where salary > 70000 ;

   select * from employeees;

   --6.
 select emp_id, emp_name,city from employeees
 where city ='nagpur';

 --7.
 select department,
 count (*) from employeees
 group by department;

 --8.
 select sum(salary) as total_salary from employeees
 where department = 'it';
 
 --9.
 select department,
 avg(salary) as avg_salary from employeees
 group by department;

 --10.
 select top(3) 
 emp_id , emp_name, salary from employeees
 order by salary desc;

 select * from employeees;

 --11.
 select emp_id,emp_name,salary,project_status,exprience from employeees
 where project_status ='completed' and exprience > 4 ;

  select * from employeees;

  --12.
  select * from employeees
  where department != 'Hr';