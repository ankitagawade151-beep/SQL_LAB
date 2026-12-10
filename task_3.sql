use demo;

create table emp_sales(
sales_id int,
emp_name varchar(100),
department varchar(100),
sales_date date,
amount int);
select * from emp_sales;

INSERT INTO emp_sales VALUES 
(1, 'Amit', 'Electronics', '2026-01-05', 5000),
(2, 'Neha', 'Electronics', '2026-01-12', 7000),
(3, 'Ravi', 'Electronics', '2026-01-20', 7000),
(4, 'Sara', 'Electronics', '2026-02-03', 3000),
(5, 'John', 'Clothing', '2026-01-08', 4000),
(6, 'Priya', 'Clothing', '2026-01-15', 6000),
(7, 'Karan', 'Clothing', '2026-02-01', 6000),
(8, 'Meena', 'Clothing', '2026-02-10', 2000),
(9, 'Dev', 'Grocery', '2026-01-10', 1500),
(10, 'Anil', 'Grocery', '2026-01-25', 2500),
(11, 'Pooja', 'Grocery', '2026-02-05', 2500),
(12, 'Rahul', 'Grocery', '2026-02-15', 1000);

-- QUE 1  ROW_NUMBER()
select emp_name,department,amount,row_number()over(partition by department order by amount) from emp_sales;

-- QUE2 RANK()
select emp_name,amount,rank() over(order by amount desc) from emp_sales;

-- QUE3 DENSE_()
select emp_name,amount,dense_rank() over(order by amount desc) from emp_sales;

-- QUE4 SUM()OVER
select emp_name,department,sales_date,amount,
sum(amount) over(partition by department order by sales_date) as "running_total" from emp_sales;

-- QUE 5 AVG()OVER
select emp_name,department,amount,
avg(amount)over (partition by  department ) as dept_avg from emp_sales;

-- QUE 6 MIN()OVER
select emp_name,department,amount,
min(amount)over (partition by department) as dept_min from emp_sales;

-- QUE7 LAG()
SELECT emp_name, department, amount,
LAG(amount) OVER (PARTITION BY department ORDER BY sales_date) AS "prev_amount",
amount - LAG(amount) OVER (PARTITION BY department ORDER BY sales_date) AS" change"
FROM emp_sales;


-- QUE8 LEAD()
SELECT emp_name, department, amount,
LEAD(amount) OVER (PARTITION BY department ORDER BY sales_date) AS next_amount
FROM emp_sales;

