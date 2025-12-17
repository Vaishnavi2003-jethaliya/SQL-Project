use employees_sales_db;

-- 1. List all employees with their department names
select e.name, d.dept_name
from employees e
left join departments d
on e.dept_id = d.dept_id;

-- 2. Find employees who do not belong to any department
select e.emp_id, e.name
from employees e 
where e.dept_id IS NULL;

-- 3. Find employees who do not have a manager
select e.emp_id, e.name
from employees e 
where e.manager_id IS NULL;

-- 4. Calculate total sales done by each employees
select e.emp_id, e.name, 
SUM(O.amount) AS total_sales
from employees e
left join orders O on e.emp_id = o.emp_id
group by e.emp_id, e.name;

-- 5. Find employees who have never made a sale
select e.emp_id, e.name
from employees e
left join orders o on e.emp_id = o.emp_id
where o.order_id IS NULL;

-- 6. Find average salary of each department
select d.dept_name,
AVG(e.salary) AS avg_salary
from employees e 
join departments d on e.emp_id = d.dept_id
group by d.dept_name;

-- 7. Employees earning above their department average
SELECT 
    e.emp_id, e.name, e.salary, d.dept_name
FROM
    employees e
        JOIN
    departments d ON e.dept_id = d.dept_id
        JOIN
    (SELECT 
        dept_id, AVG(salary) AS avg_salary
    FROM
        employees
    WHERE
        dept_id IS NOT NULL
    GROUP BY dept_id) dept_avg ON e.dept_id = dept_avg.dept_id
WHERE
    e.salary > dept_avg.avg_salary;
    
-- 8. Find departments without employees
select d.dept_id, d.dept_name
from departments d
left join employees e on d.dept_id = e.dept_id
where e.emp_id IS NULL;

-- 9. Find top3 highest salaries 
select e.emp_id, e.name, e.salary
from employees e 
order by e.salary DESC limit 3 ;

-- 10. Find duplicate salaries among employees
select e.salary,
COUNT(*) AS count
from employees e 
group by e.salary
having COUNT(*) > 1;

-- 11. Employees with no orders
select e.emp_id, e.name
from employees e 
left join orders o on e.emp_id = o.emp_id
where o.order_id IS NULL;

-- 12. Department wise total sales
select d.dept_name,
SUM(o.amount) AS total_sales
from departments d 
left join employees e on d.dept_id = e.dept_id
left join orders o on e.emp_id = o.emp_id
group by d.dept_name;
