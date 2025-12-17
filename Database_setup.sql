-- create a database 
create database employees_sales_db;
use employees_sales_db;

-- create a tables
create table departments(
dept_id int primary key,
dept_name varchar(50)
);
create table employees(
emp_id int primary key,
name varchar(50),
dept_id int,
salary int,
manager_id int,
hire_date date,
foreign key (dept_id) references departments(dept_id)
);
create table orders(
order_id int primary key,
emp_id int,
order_date date,
amount int,
foreign key (emp_id) references employees(emp_id)
);

-- insert data in table
insert into departments (dept_id, dept_name) values
(1, 'HR'),
(2, 'Engineering'),
(3, 'Sales'),
(4, 'Marketing'),
(5, 'Finance');
insert into employees (emp_id, name, dept_id, salary, manager_id, hire_date) values
(101, 'Alice', 2, 70000, 105, '2022-01-10'),
(102, 'Bob', 3, 50000, 106, '2021-03-15'),
(103, 'Charlie', 2, 80000, 105, '2020-06-20'),
(104, 'David', 1, 40000, null, '2019-09-01'),
(105, 'Eva', 2, 90000, null, '2018-11-12'),
(106, 'Frank', 3, 60000, null, '2020-02-18'),
(107, 'Grace', null, 45000, 106, '2023-04-10'),
(108, 'Helen', 4, 55000, 106, '2021-08-05'),
(109, 'Ian', 3, 50000, 106, '2022-07-22'),
(110, 'Jane', 5, 75000, null, '2020-12-01');
insert into orders (order_id, emp_id, order_date, amount) values
(1, 102, '2023-01-10', 300),
(2, 102, '2023-02-15', 700),
(3, 106, '2023-03-01', 1200),
(4, 103, '2023-03-12', 500),
(5, 103, '2023-04-10', 800),
(6, 108, '2023-05-05', 400),
(7, 109, '2023-06-18', 600),
(8, 109, '2023-07-20', 900),
(9, 110, '2023-08-11', 1500);


select * from employees;

select * from departments;

select * from orders;

