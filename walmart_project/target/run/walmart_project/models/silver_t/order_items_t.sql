
  
    
        create or replace table `walmart`.`silver_t`.`order_items_t`
      
      
    
      using delta
    
  
      
      
      
      
      
      
      
      
      as
      SELECT
    *, 
    current_timestamp() AS processed_at
FROM 
    `walmart`.`bronze`.`order_items`
  