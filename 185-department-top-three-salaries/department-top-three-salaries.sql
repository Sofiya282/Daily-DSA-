# Write your MySQL query statement below
with cte as
(
    select d.name as Department,e.name as Employee,e.salary as Salary,dense_rank() over(partition by d.name order by e.salary desc) as row_num
    from Employee e
    join Department d
        on e.departmentId = d.id
    
)
select Department, Employee, Salary from cte
where row_num <=3;
    


