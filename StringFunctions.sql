#String functions

select length('skyfall');

select first_name,length(first_name)
from employee_demographics
order by 2;

select first_name,concat(first_name," ",last_name)
from employee_demographics
order by 2;

select first_name,replace(first_name,'a','z')
from employee_demographics
order by 2;

select upper ('sky');
select lower('sky');

select first_name,upper(first_name)
from employee_demographics;

select first_name,lower(first_name)
from employee_demographics;

select trim('      sky         ');
select rtrim('      sky         ');
select ltrim('      sky         ');

select first_name,left(first_name,4)
from employee_demographics;

select first_name,right(first_name,4)
from employee_demographics;

select first_name,substring(first_name,3,3)
from employee_demographics;

select birth_date,substring(birth_date,6,2)
from employee_demographics;

select locate('x','Alexander');

select first_name,LOCATE('An',first_name)
from employee_demographics;

select first_name,last_name,
concat (first_name,last_name) as full_name
from employee_demographics;



