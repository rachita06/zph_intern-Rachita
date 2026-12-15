SELECT emp_id, emp_name, department, salary
FROM Zakipoint_db.employess;
--row numbers
select * from employess;
select *, row_number() over (order by salary desc) as rn
from employess;

--partition
select *, row_number() over (partition by department order by salary desc) as rnp
from employess;


--find highest paying employee in each department

select * from(
select *, row_number() over (partition by department order by salary desc) as rnp
from employess) as temps
where rnp = 1;

--rank
select *, rank() over (partition by department order by salary desc) as rank_no
from employess;

--dense rank
select *, dense_rank() over (partition by department order by salary desc) as denserank_no
from employess;

--lag 
select *, lag(salary) over (order by salary desc)
as prev_emp_salary
from employess;

--lead
select *, lead(salary) over (order by salary desc)
as next_emp_salary
from employess;
create index idx_employess on employess(emp_name);

EXPLAIN SELECT * FROM employess WHERE emp_name = 'Amit';















