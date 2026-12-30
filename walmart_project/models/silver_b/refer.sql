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

    -- order_items_t columns (excluding order_id and product_id which come from the orders_t table)
    oi.order_item_id,
    oi.quantity,
    oi.unit_price,
    oi.line_amount,
    oi.created_timestamp as order_item_created_timestamp,
    oi.updated_timestamp as order_item_updated_timestamp,
    oi.is_active as order_item_is_active,
    oi.processed_at as order_item_processed_at,

    -- products_t columns
    p.product_id,
    p.product_name,
    p.category,
    p.brand,
    p.price,
    p.created_timestamp as product_created_timestamp,
    p.updated_timestamp as product_updated_timestamp,
    p.is_active as product_is_active,
    p.processed_at as product_processed_at,

    -- stores_t columns (excluding store_id which comes from the orders_t table)
    s.store_name,
    s.city as store_city,
    s.province as store_province,
    s.country as store_country,
    s.created_timestamp as store_created_timestamp,
    s.updated_timestamp as store_updated_timestamp,
    s.is_active as store_is_active,
    s.processed_at as store_processed_at,

    -- employees_t columns (excluding store_id which comes from orders_t table)
    e.employee_id,
    e.first_name as employee_first_name,
    e.last_name as employee_last_name,
    e.email as employee_email,
    e.job_title,
    e.salary,
    e.created_timestamp as employee_created_timestamp,
    e.updated_timestamp as employee_updated_timestamp,
    e.is_active as employee_is_active,
    e.processed_at as employee_processed_at

    