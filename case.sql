select first_name,last_name,
case 
	when age<=30 then 'young'
    when age between 31 and 50 Then 'old'
    when age>=50 then  'On deaths door' 
end as age_bracket
from employee_demographics;

select first_name,last_name,
case 
	when salary<50000 then salary+(salary*0.05)
    when salary>50000 then salary+(salary*0.07)
end as newsalary,
case
	when dept_id=6 then salary*.10
end as bonus	
from employee_salary;

s#elect*from employee_demographics;
#select*from parks_departments;