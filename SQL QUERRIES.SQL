--Retrieve all the data from each of the five tables
select * from customers
select * from departments
select * from employees
select * from regions
select * from sales


--List each employee's ID, first name, department and hire date, numbering the rows by hire date.

select employee_id,first_name,department,hire_date,ROW_NUMBER() OVER (ORDER BY hire_date, employee_id)
from employees