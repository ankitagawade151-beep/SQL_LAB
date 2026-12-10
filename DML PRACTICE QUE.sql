create database EMPLOYEES;
CREATE TABLE emps(
emp_id int,
emp_name varchar(100),
dept varchar(100),
city varchar(100),
salary int,
hire_date date,
manager_id int);

select * from emps;

INSERT INTO emps  (emp_id, emp_name, dept, city, salary, hire_date, manager_id) values
(1, 'Aarav Shah', 'IT', 'Pune', 72000, '2021-03-15', default),
(2, 'Sneha Rao', 'HR', 'Mumbai', 48000, '2022-07-01', 1),
(3, 'Karan Mehta', 'Sales', 'Delhi', 55000, '2023-01-10', 1),
(4, 'Priya Nair', 'IT', 'Pune', 64000, '2020-11-23', 1),
(5, 'Ramesh Iyer', 'Finance', 'Mumbai', 59000, '2019-05-30', default),
(6, 'Anita Desai', 'Sales', 'Pune', 41000, '2024-02-12', 3);

select emp_name,salary from emps
where dept like "IT";

-- que 2
select emp_name from emps where salary>50000 and city = "pune";

-- que 3
select emp_name from emps where hire_date between "2022-01-01" and "2023-12-31"; 

-- que4
select * from EMPS WHERE CITY regexp("PUNE"|"MUMBAI"|"DELHI") OR MANAGER_ID IS NULL;

-- QUE 5
SELECT * from emps where emp_name LIKE "A%";

-- QUE6
SELECT * from emps where emp_name REGEXP "SH$";

-- QUE7
SELECT * from emps where emp_name like "%an%";

-- que8
select * from emps
where dept like "_a___";

-- QUE9
SELECT DEPT,COUNT(*) FROM emps 
GROUP BY DEPT;

-- QUE 10
SELECT CITY,AVG(SALARY) FROM emps
GROUP BY CITY;

-- QUE 11
SELECT DEPT, SUM(SALARY) AS TOTAL_SALARY FROM EMPS
GROUP BY DEPT;

-- QUE 12
SELECT DEPT,CITY,COUNT(*) FROM EMPS
WHERE SALARY>30000
GROUP BY DEPT,CITY;

-- QUE 13
SELECT DEPT,COUNT(*) FROM EMPS
GROUP BY DEPT
HAVING COUNT(*)>3;

-- QUE14
SELECT CITY,AVG(SALARY) FROM EMPS
GROUP BY CITY
HAVING AVG(SALARY)>60000;

-- QUE15
SELECT DEPT,SUM(SALARY) FROM EMPS
group by DEPT
HAVING SUM(SALARY)between 200000 AND 500000;

-- QUE16
SELECT DEPT,AVG(SALARY) FROM EMPS
WHERE DEPT <>("HR")
GROUP BY DEPT
HAVING  AVG(SALARY)>45000
ORDER BY AVG(SALARY) DESC;

-- QUE17
SELECT EMP_ID,EMP_NAME,DEPT,CITY,SALARY,HIRE_DATE,MANAGER_ID FROM EMPS
ORDER BY SALARY DESC
LIMIT 5;

-- QUE 18
SELECT emp_id, emp_name, dept, city, hire_date
FROM EMPS
ORDER BY hire_date DESC
LIMIT 3;

-- QUE 19
SELECT emp_id, emp_name, dept, city, salary
FROM EMPS
ORDER BY salary DESC
LIMIT 5 OFFSET 5;

-- QUE20
SELECT DISTINCT SALARY FROM EMPS
order by SALARY DESC
LIMIT 1 OFFSET 2;

-- QUE 21
SELECT city, COUNT(*) AS headcount FROM EMPS
WHERE emp_name LIKE 'S%'
GROUP BY city
ORDER BY headcount DESC
LIMIT 3;

-- QUE 22
SELECT emp_id, emp_name, dept, city, salary
FROM EMPS
WHERE city = "Pune"
ORDER BY emp_name ASC
LIMIT 10 ;

-- 23 
SELECT dept, AVG(salary) AS avg_salary, COUNT(*) AS employee_count FROM EMPS
WHERE hire_date > "2021-12-31"
GROUP BY dept
HAVING COUNT(*) > 2
ORDER BY avg_salary DESC
LIMIT 2 OFFSET 1;

-- QUE 24
SELECT city, COUNT(*) AS employee_count FROM EMPS
WHERE emp_name LIKE '%ar%'
GROUP BY city
HAVING COUNT(*) >= 2
ORDER BY employee_count DESC
LIMIT 3;