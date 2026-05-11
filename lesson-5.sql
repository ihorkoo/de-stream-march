select
    first_name, last_name, salary, commission_pct
from
    public.employees
where
    first_name LIKE 'A%o'



------



select
    department_id,
    count(employee_id),
    round(avg(salary), 2) as "avg_salary"
from
    employees
where
    department_id != 50
group by
    department_id
having
    avg(salary) > 5000
order by
    avg_salary