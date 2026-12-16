select*
from employee_demographics;
select*
from employee_salary;


DELIMITER $$
create trigger employee_insert
	after insert on employee_salary
    for each row 
begin
	INSERT into employee_demographics(employee_id,first_name,last_name)
    values (New.employee_id,New.first_name,New.last_name);
End $$
Delimiter ;

insert into employee_salary(employee_id,first_name,last_name,occupation,salary,dept_id)
values(13,'JeanRalphio','saperstein','Entertainment 720 CEO',1000000,NULL);


#Events

select*
from employee_demographics;

DELIMITER $$
create event delete_retirees
on schedule every 30 second
Do
Begin
	select*
    from employee_demographics
    where age>=60;
end
DELIMITER ;	

show variables like 'event%';