
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select payment_method
from `walmart`.`silver_t`.`orders_t`
where payment_method is null



  
  
      
    ) dbt_internal_test