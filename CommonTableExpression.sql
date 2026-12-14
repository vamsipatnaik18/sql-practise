with cte_example as
	(select gender,Avg(salary) avg_salary,max(salary) max_salary,min(salary) min_salary,count(salary) count_salary
	from employee_demographics dem 
	join employee_salary sal
		on dem.employee_id=sal.employee_id
	group by gender)
    
#select*from cte_example
select avg(avg_salary)
from cte_example
;	

select Avg(avg_salary)
from(select gender,Avg(salary) avg_salary,max(salary) max_salary,min(salary) min_salary,count(salary) count_salary
from employee_demographics dem 
join employee_salary sal
		on dem.employee_id=sal.employee_id
	group by gender
    )example_subquery
    ;
    
    
    with cte_example as
	(select gender,Avg(salary) avg_salary,max(salary) max_salary,min(salary) min_salary,count(salary) count_salary
	from employee_demographics dem 
	join employee_salary sal
		on dem.employee_id=sal.employee_id
	group by gender)
    
#select*from cte_example
select avg(avg_salary)
from cte_example
;	
    
    
with CTE_Example as
(
select employee_id,gender,birth_date
from employee_demographics
where birth_date>'1985-01-01'
),
CTE_Example2 as
(
select employee_id,salary
from employee_salary
where salary>50000
)

select*
from cte_example
join cte_example2 
	on cte_example.employee_id=cte_example2.employee_id
;
    
    
    
    
    