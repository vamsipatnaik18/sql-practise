select gender,Avg(salary) as avg_salary
from employee_demographics dem 
join employee_salary sal
	on dem.employee_id=sal.employee_id
group by gender
;


select gender,Avg(salary) over()
from employee_demographics dem 
join employee_salary sal
	on dem.employee_id=sal.employee_id
;

select gender,Avg(salary) over(partition by gender)
from employee_demographics dem 
join employee_salary sal
	on dem.employee_id=sal.employee_id
;


select dem.first_name,dem.last_name,gender,Avg(salary) over(partition by gender)
from employee_demographics dem 
join employee_salary sal
	on dem.employee_id=sal.employee_id
;


select dem.first_name,dem.last_name,Avg(salary) as avg_salary
from employee_demographics dem 
join employee_salary sal
	on dem.employee_id=sal.employee_id
group by dem.first_name,dem.last_name,gender;	


select dem.first_name,dem.last_name,sum(salary) as sum_salary
from employee_demographics dem 
join employee_salary sal
	on dem.employee_id=sal.employee_id
group by dem.first_name,dem.last_name,gender
;	

select dem.first_name,dem.last_name,gender,sum(salary) over(partition by gender order by dem.employee_id) as rolling_total
from employee_demographics dem 
join employee_salary sal
	on dem.employee_id=sal.employee_id
;

select dem.first_name,dem.last_name,gender,salary,
row_number()over()
from employee_demographics dem 
join employee_salary sal
	on dem.employee_id=sal.employee_id
;


select dem.first_name,dem.last_name,gender,salary,
row_number()over(partition by gender order by salary desc) as row_no,
rank() over(partition by gender order by salary desc) as rank_no,
dense_rank() over(partition by gender order by salary desc) dense_rank_num,
sum(salary) over(partition by gender order by salary desc) as  sum_num
from employee_demographics dem 
join employee_salary sal
	on dem.employee_id=sal.employee_id
;




