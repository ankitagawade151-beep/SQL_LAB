create database subq;
use subq;
CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50),
    location VARCHAR(50)
);
CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    salary INT,
    dept_id INT,
    manager_id INT,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);
CREATE TABLE Projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(50),
    dept_id INT,
    budget INT,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);

CREATE TABLE Employee_Project (
    emp_id INT,
    project_id INT,
    hours_worked INT,
    FOREIGN KEY (emp_id) REFERENCES Employees(emp_id),
    FOREIGN KEY (project_id) REFERENCES Projects(project_id)
);
INSERT INTO Departments VALUES
(1,'HR','Mumbai'),
(2,'IT','Pune'),
(3,'Finance','Delhi'),
(4,'Sales','Bangalore');

INSERT INTO Employees VALUES
(101,'Amit',50000,2,NULL),
(102,'Neha',60000,2,101),
(103,'Rahul',45000,1,NULL),
(104,'Pooja',70000,3,NULL),
(105,'Karan',40000,4,104),
(106,'Sneha',55000,2,101);
INSERT INTO Projects VALUES
(201,'Payroll System',2,300000),
(202,'Recruitment Portal',1,150000),
(203,'Accounting App',3,250000),
(204,'Sales Dashboard',4,200000);
INSERT INTO Employee_Project VALUES
(101,201,40),
(102,201,35),
(103,202,30),
(104,203,45),
(105,204,25),
(106,201,20);


select * from Employees;
select * from Departments;
select * from Projects;
select * from Employee_Project;

-- 1 display the employees whose salary is greater than the average saray of all employees
select emp_name from employees
where salary >(
select avg(salary) from employees);

-- 2 find the employee with the highest salary
select emp_name from employees
where salary =(
select max(salary) from employees);

-- 3 FIND THE EMPLOYEES WHO EARN LESS THAN 'NEHA'
select * from employees
WHERE SALARY<
(SELECT SALARY from employees
WHERE EMP_NAME="NEHA");

 -- 4 DISPLAY THE PROJECT WITH THE LOWEST BUDGET
CREATE  VIEW Q4 AS
SELECT * FROM PROJECTS
WHERE BUDGET=(
SELECT MIN(BUDGET) FROM PROJECTS);

-- 5 FIND THE EMPLOYEES WHO WORK IN THE SAME DEPARTMENT AS 'KARAN'
CREATE  VIEW Q5 AS
SELECT EMP_NAME FROM employees
WHERE DEPT_ID = (
SELECT DEPT_ID FROM employees
WHERE emp_name = 'Karan');

-- 6 DISPLAY THE EMPLOYEES WHOSE SARARY IS EQUAL TO THE MINIMUM SALARY IN THE COMPANY 
CREATE  VIEW Q6 AS
SELECT EMP_NAME FROM employees
WHERE SALARY =(
SELECT MIN(SALARY) FROM employees);

-- 7 FIND THE NAME OF THE EMPLOYEE WHO HAS WORKED THE FEWEST HOURS ON ANY PROJECTS
CREATE  VIEW Q7 AS
SELECT emp_name FROM employees
WHERE emp_id = (
SELECT emp_id FROM EMPLOYEE_PROJECT
ORDER BY hours_WORKED
LIMIT 1);

-- 8 DISPLAY THE EMPLOYEES WHO WORK IN DEPARTMENTS LOCATED IN 'PUNE' OR 'MUMBAI'
CREATE VIEW Q8 AS
SELECT * FROM employees
WHERE DEPT_ID IN(
SELECT DEPT_ID FROM DEPARTMENTS
WHERE LOCATION IN('PUNE','MUMBAI'));

-- 9 FIND THE EMPLOYEES WHO ARE ASSIGNED TO AT LEAST ONE PROJECT
CREATE VIEW Q9 AS
SELECT EMP_NAME FROM employees
WHERE DEPT_id IN (
SELECT DEPT_id FROM PROJECTS);

-- 10 FIND THE DEPARTMENTS THAT HAVE NO EMPLOYEES
CREATE VIEW Q10 AS 
SELECT * FROM departments
WHERE dept_id NOT IN (
SELECT dept_id FROM employees);

-- 11 FIND THE NAMES OF EMPLOYEES WHO WORK IN THE  DEPARTMENT THAT HAS THE PROJECT WITH THE HIGHEST BUDGET
create view q11 as
SELECT * from employees
where dept_id=(
SELECT DEPT_ID FROM PROJECTS
WHERE BUDGET=(
SELECT MAX(BUDGET)FROM PROJECTS));

-- 12 find the names of employees who earn more than the average salary of the dept in which 'karan' works.
create view q12 as
select * from employees
where salary>(
select avg(salary) from employees
where dept_id=(
select dept_id from employees
where emp_name ="karan"));

-- 13 display the name of the employees who has worked the maximum hours on any projects
create view q13 as
SELECT * FROM employees
WHERE emp_id = (
SELECT emp_id FROM employee_project
where hours_worked=(
select max(hours_worked) from employee_project));


-- 14 find the name of the employees  whose salary is greater than the salary of neha
create view q14 as
SELECT emp_name FROM employees
WHERE salary > (
SELECT salary FROM employees
WHERE emp_name = 'Neha');

-- display the names of departments that have a project whose budget is greater than the average project budget
create view q15 as
select dept_name from departments
where dept_id in(
select dept_id from projects
where budget>(
select avg(budget) from projects));