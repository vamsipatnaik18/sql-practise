#Temp Tables 
select*
from employee_demographics;
select*
from employee_salary;

create temporary table temp_tables
(
first_name varchar(50),
last_name varchar(50),
favorite_movie varchar(100)
);
select*
from temp_tables;

insert into temp_tables
values('Alex','Frebreg','Lord of rings:The two tower');
select*
from temp_tables;

select*
from employee_salary;

create temporary table salary_over_50k
select*
from employee_salary
where salary>50000;

select
*from salary_over_50k;


