
  
    
        create or replace table `walmart`.`silver_t`.`customers_t`
      
      
    
      using delta
    
  
      
      
      
      
      
      
      
      
      as
      SELECT
    *, 
    current_timestamp() AS processed_at
FROM 
    `walmart`.`bronze`.`customers`
  