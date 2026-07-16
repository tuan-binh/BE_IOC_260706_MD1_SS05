create database bt_xuat_sac_2;

CREATE TABLE departments
(
    dept_id   SERIAL PRIMARY KEY,
    dept_name VARCHAR(100)
);
CREATE TABLE employees
(
    emp_id    SERIAL PRIMARY KEY,
    emp_name  VARCHAR(100),
    dept_id   INT REFERENCES departments (dept_id),
    salary    NUMERIC(10, 2),
    hire_date DATE
);
CREATE TABLE projects
(
    project_id   SERIAL PRIMARY KEY,
    project_name VARCHAR(100),
    dept_id      INT REFERENCES departments (dept_id)
);

-- câu 1:
select e.emp_name, d.dept_name, e.salary
from employees as e
         join departments as d on e.dept_id = d.dept_id;

-- câu 2:
select sum(salary)
from employees;
select avg(salary)
from employees;
select min(salary)
from employees;
select max(salary)
from employees;
select count(emp_id)
from employees;

-- câu 3:
select d.dept_name, avg(e.salary)
from employees e
         join departments d on e.dept_id = d.dept_id
group by d.dept_id
having avg(e.salary) > 15000000;

-- câu 4:
select d.dept_name, e.emp_name, p.project_name
from employees e
         join departments d on e.dept_id = d.dept_id
         join projects p on d.dept_id = p.dept_id;

-- câu 5:
-- 1. tìm max lương của từng phòng ban
select max(salary)
from employees
group by dept_id;
-- 2. tìm nhân viên có lương cao bằng
select *
from employees
where (salary, dept_id) IN (select max(salary), dept_id from employees group by dept_id)

