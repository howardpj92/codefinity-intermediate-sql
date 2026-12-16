nested_subqueries/challenge_non_tech_department_employees/query.sql

-- 1. how to check if a table has duplicate data

-- select count(*) 'row count', count(distinct product_id) 'product count' from dbo.shipments
-- select product_id, count(*) from dbo.shipments 
-- group by product_id

-- check for duplicates
/*
select last_name, first_name, count(*) as occurentCount
from employees
group by last_name, first_name
having count(*) > 1
*/
-- 2. how to compare 2 tables
-- compare 2 tables
/*
select 
d.name,
@@ -31,48 +26,14 @@ end as DataStatus
FROM employees e
full join department d on d.name = e.department
*/

-- 3. Query works but wrong results, syntax may be correct but wrong count how to troubleshoot
-- query wrong results, syntax may be correct but wrong count how to troubleshoot
-- check joins like for how I fixed

-- 4. most complex query 
-- my example row_num to handle duplicates
-- most complex query will use row_num to handle duplicates,

-- 5. difference between where vs HAVING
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

-- 6. coalesce() function
-- pick the first non null value, example at VH where there were several columns that may or may not have a value and business picked the order they wanted to choose from
select spid, sales_person,
    coalesce(team, sales_person) as 'Team,
    location
from dbo.people

-- 7. Case when example
    -- used it when I requested to show risk level either high, medium or low on a particular value to flag on dashboad to CSBs need to address number of errors

select id,
    case
        when count(dq.no_errors) < 2 then 'low'
        when count(dq.no_errors) = 3 and dq.no_errors >= 6 then 'medium'
        when count(dq.no_errors) >= 7 then 'high'
    else 'No data'
    end as RiskLevel
from dq_summary dq
group by id
    
-- 8. SQL Limitations & Alternatives

-- 9. Denormalized data - example where we did not want normalized such as using for dashboard and having all columns in one place accessible for business user
    where salary > '60000.00'`

