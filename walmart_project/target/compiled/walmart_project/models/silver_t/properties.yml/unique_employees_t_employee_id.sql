
    
    

select
    employee_id as unique_field,
    count(*) as n_records

from `walmart`.`silver_t`.`employees_t`
where employee_id is not null
group by employee_id
having count(*) > 1


