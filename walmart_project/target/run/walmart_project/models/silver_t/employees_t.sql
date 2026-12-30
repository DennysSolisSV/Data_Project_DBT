
  
    
        create or replace table `walmart`.`silver_t`.`employees_t`
      
      
    
      using delta
    
  
      
      
      
      
      
      
      
      
      as
      SELECT
    *, 
    current_timestamp() AS processed_at
FROM 
    `walmart`.`bronze`.`employees`
  