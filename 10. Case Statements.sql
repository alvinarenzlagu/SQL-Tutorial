-- CASE statements

select first_name, last_name, age,
case
	WHEN age <= 30 THEN 'Young'
    when age BETWEEN  31 and 50 THEN 'Old'
    when age >= 50 THEN 'Senior'
end as age_label
from employee_demographics;

-- Pay Increase and Bonuse
-- < 50000 = 5%
-- > 50000 = 7%
-- Finance = 10% 
select first_name, last_name, salary,
case
	when salary < 50000 then salary * 1.05
    when salary > 50000 then salary * 1.07
end as year_end_salary,
case
	when dept_id = 6 then salary * 0.10
end as bonus
from employee_salary;