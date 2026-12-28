


SELECT
    *, 
    current_timestamp() AS processed_at
FROM 
    `walmart`.`bronze`.`orders` 
WHERE 
    is_active = 'Y'

