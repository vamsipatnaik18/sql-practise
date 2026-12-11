select gender
from employee_demographics
group by gender;

select gender,Avg(age)             #Aggreate functions-- max,min,avg,count
from employee_demographics
group by gender;

select occupation,salary
from employee_salary
group by occupation,salary;

select gender,Avg(age),max(age),min(age),count(age)
from employee_demographics
group by gender;

/*Order By*/

#1.Default Ascending order
select*
from employee_demographics
order by first_name;

#2.Descending order

select*
from employee_demographics
order by  first_name desc;

select*
from employee_demographics
order by gender,age;

select*
from employee_demographics
order by gender,age desc;


#--Having vs Where--

/*select gender,avg(age)
from employee_demographics
where avg(age)>40
group by gender;            #we cannot use aggregate functions with where clause
*/

select gender,avg(age)
from employee_demographics
group by gender
having avg(age)>40; 

#limiting and aliasing

select*
from employee_demographics
order by age desc
limit 2,5;

#Aliasing--way to change the name of a column

select gender,avg(age) as avg_age
from employee_demographics
group by gender
having avg(age)>40; 
