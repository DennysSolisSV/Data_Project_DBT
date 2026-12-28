
  
    
        create or replace table `walmart`.`dbt_schema_silver_t`.`orders_t`
      
      
    using delta
  
      
      
      
      
      
      
      
      
      as
      SELECT
    *, 
    current_timestamp() AS processed_at
FROM 
    `walmart`.`bronze`.`orders` 
WHERE 
    is_active = 'Y'
  