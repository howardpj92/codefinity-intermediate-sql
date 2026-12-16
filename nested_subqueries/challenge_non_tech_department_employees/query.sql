/*
select *
from employees
ORDER BY Last_name, first_name

-- i see Ethan Hernandez in Inoformation Technology and Research and Development
*/

-- check for duplicates
/*
select last_name, first_name, count(*) as occurentCount
from employees
group by last_name, first_name
having count(*) > 1
*/
-- compare 2 tables
/*
select 
d.name,
e.department,
case
    when d.name is null then 'Data in table 2 only'
    when e.department is null then 'Data in table 1 only'
    else 'Data in both tables'
end as DataStatus
FROM employees e
full join department d on d.name = e.department
*/
-- query wrong results, syntax may be correct but wrong count how to troubleshoot
-- check joins like for how I fixed

-- most complex query will use row_num to handle duplicates,

-- difference between where vs HAVING
-- where is filter like on date = 
-- having filters on aggregate data works with group by

`select * from employees
    where salary > '60000.00'

--select * from dbo.shipments
--where [date] = '2025-01-01' and spid = 'sp01'

--select spid, sum(boxes) as [total boxes]
--from dbo.shipments
--group by spid
--having sum(boxes) > 2000000
