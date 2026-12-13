/*Subqueries*/

select*
from employee_demographics
where employee_id in
					(
                    select employee_id 
                    from employee_salary
                    where dept_id=1)
                    
;

select first_name,salary,AVG(salary)
from employee_salary
group by first_name,salary
;

select gender,Avg(age),max(age),min(age),count(age)
from employee_demographics
group by gender;

select AVG('MAX(age)'	)
FROM
(select gender,Avg(age),max(age),min(age),count(age)
from employee_demographics
group by gender) as agg_table	

;