--Retrieve all the data from each of the five tables
select * from customers
select * from departments
select * from employees
select * from regions
select * from sales

--Task 2: Window functions refresher

--List each employee's ID, first name, department and hire date, numbering the rows by hire date.

select employee_id,first_name,department,hire_date,ROW_NUMBER() OVER (ORDER BY hire_date, employee_id)
from employees

--Show each employee's ID, first name and hire date, numbering the rows separately within each department.

select employee_id,first_name,hire_date,department,Row_number() OVER(Partition by department ORDER BY hire_date, employee_id)
from employees

--Task 3: Ranking

--Number the employees in each department from highest to lowest salary.

select employee_id,first_name,last_name,salary,department, 
        Rank() Ove
        r(Partition by department order by salary desc ,employee_id )
from employees

--Rank all employees by salary, highest first.

SELECT employee_id,
       first_name,
       last_name,
       salary,
       department,
       RANK() OVER (ORDER BY salary DESC NULLS LAST) AS salary_rank
FROM employees
ORDER BY salary_rank, employee_id;

--For employees in First Aid, Movies and Computers hired on or 
--before 31 December 2005, rank salaries within each department.

SELECT employee_id,
       first_name,
       last_name,
       salary,
       department,
       RANK() OVER (PARTITION BY department
                    ORDER BY salary DESC NULLS LAST) AS salary_rank
FROM employees
WHERE department IN ('First Aid', 'Movies', 'Computers')
  AND hire_date <= '2005-12-31'
ORDER BY department, salary_rank, employee_id;

--For employees in First Aid, Movies and Computers hired on or 
--before 31 December 2005, rank salaries within each department(
						--return only the top 3 in each of these departments. 
						--You can't use salary_rank in the same query's WHERE, so wrap the query in a CTE or subquery.
							--)

select * from (				
		SELECT employee_id,
		       first_name,
		       last_name,
		       salary,
		       department,
		       RANK() OVER (PARTITION BY department
		                    ORDER BY salary DESC NULLS LAST) AS salary_rank
		FROM employees
		WHERE department IN ('First Aid', 'Movies', 'Computers')
		  AND hire_date <= '2005-12-31'
		ORDER BY department, salary_rank, employee_id
		)
where salary_rank <= 3


--Count the employees in each department, largest first.

SELECT department,
       COUNT(*) AS employee_count
FROM employees
GROUP BY department
ORDER BY employee_count DESC, department;

--Find the employees with the fifth-ranked salary in each department.
select * from (
			select employee_id,first_name,salary,department,dense_Rank() Over(partition by department order by salary desc ) as salary_rank
			from employees
			) as rankings
where salary_rank = 5

--Using a CTE, count each customer's purchases. Then compare ROW_NUMBER, RANK and DENSE_RANK on those counts.

with customer_purchases as (
				select C.customer_id,C.customer_name,count(S.order_id) as count_p
				from sales S
				Join customers C
				on C.customer_id = S.customer_id
				group by 1,2
				order by 3 desc
				)

select customer_id,customer_name,count_p,
		ROW_NUMBER() Over(order by count_p desc),
		Rank() Over(order by count_p desc),
		Dense_rank() Over(order by count_p desc)
from customer_purchases
order by count_p desc

--Task 4: NTILE

--Split all employees into five groups by salary.

SELECT employee_id,first_name,last_name,salary,
		NTILE(5) OVER(order by salary desc,employee_id) as salary_group
FROM employees
order by salary_group, salary desc



