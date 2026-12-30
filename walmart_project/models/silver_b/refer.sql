SELECT 
    --customers_t columns
    c.customer_id,
    c.first_name as customer_first_name,
    c.last_name as customer_last_name,
    c.email as customer_email,
    c.phone as customer_phone,
    c.city as customer_city,
    c.province as customer_province,
    c.country as customer_country,
    c.created_timestamp as customer_created_timestamp,
    c.updated_timestamp as customer_updated_timestamp,
    c.is_active as customer_is_active,
    c.processed_at as customer_processed_at,