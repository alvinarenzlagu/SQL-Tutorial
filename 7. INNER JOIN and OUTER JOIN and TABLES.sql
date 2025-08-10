-- JOINS

select *
from employee_demographics
;

select *
from employee_salary
;

-- INNER JOIN
select dem.employee_id, age, occupation
from employee_demographics dem
inner join employee_salary sal
	on dem.employee_id = sal.employee_id
;

-- OUTER JOIN
select *
from employee_demographics dem
right join employee_salary sal
	on dem.employee_id = sal.employee_id
;

-- SELF JOIN
select emp1.employee_id emp_santa, 
emp1.first_name first_name_santa,
emp1.last_name last_name_santa,
emp2.employee_id emp_name, 
emp2.first_name first_name_emp,
emp2.last_name last_name_emp
from employee_salary emp1
join employee_salary emp2
	on emp1.employee_id + 1 = emp2.employee_id
;

-- JOINING MULTIPLE TABLES TOGETHER
select dem.first_name, pd.department_name
from employee_demographics dem
inner join employee_salary sal
	on dem.employee_id = sal.employee_id
inner join parks_departments pd
	on sal.dept_id = pd.department_id
;

select *
from parks_departments;