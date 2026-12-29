
    
    

select
    product_id as unique_field,
    count(*) as n_records

from `walmart`.`silver_t`.`products_t`
where product_id is not null
group by product_id
having count(*) > 1


