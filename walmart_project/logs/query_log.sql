-- created_at: 2026-12-30T02:08:39.223048431+00:00
-- finished_at: 2026-12-30T02:08:40.551425237+00:00
-- elapsed: 1.3s
-- outcome: success
-- dialect: databricks
-- node_id: not available
-- query_id: 01f203f5-edc1-19c0-b67a-c6b1ef2b0497
-- desc: list_relations_in_parallel (UC)

SELECT
    table_name,
    if(table_type IN ('EXTERNAL', 'MANAGED', 'MANAGED_SHALLOW_CLONE', 'EXTERNAL_SHALLOW_CLONE'), 'table', lower(table_type)) AS table_type,
    lower(data_source_format) AS file_format,
    table_schema,
    table_owner,
    table_catalog,
    if(
    table_type IN (
        'EXTERNAL',
        'MANAGED',
        'MANAGED_SHALLOW_CLONE',
        'EXTERNAL_SHALLOW_CLONE'
    ),
    lower(table_type),
    NULL
    ) AS databricks_table_type
FROM `system`.`information_schema`.`tables`
WHERE table_catalog = 'walmart'
    AND table_schema = 'silver_t';

-- created_at: 2026-12-30T02:08:40.607272807+00:00
-- finished_at: 2026-12-30T02:08:40.953399602+00:00
-- elapsed: 346ms
-- outcome: success
-- dialect: databricks
-- node_id: not available
-- query_id: 01f203f5-ee9e-1e87-b234-e74a04fc270e
-- desc: execute adapter call
/* {"app": "dbt", "connection_name": "", "dbt_version": "2.0.0", "invocation_id": "01a2c4b4-d1b9-7642-a489-6c27a0fa840a", "profile_name": "walmart_project", "target_name": "dev"} */
SHOW SCHEMAS IN `walmart`;

-- created_at: 2026-12-30T02:08:41.011466707+00:00
-- finished_at: 2026-12-30T02:08:41.924370435+00:00
-- elapsed: 912ms
-- outcome: success
-- dialect: databricks
-- node_id: model.walmart_project.test
-- query_id: 01f203f5-eed3-101c-b5de-56d995a451f6
-- desc: get_relation > list_relations call

SELECT
    table_name,
    if(table_type IN ('EXTERNAL', 'MANAGED', 'MANAGED_SHALLOW_CLONE', 'EXTERNAL_SHALLOW_CLONE'), 'table', lower(table_type)) AS table_type,
    lower(data_source_format) AS file_format,
    table_schema,
    table_owner,
    table_catalog,
    if(
    table_type IN (
        'EXTERNAL',
        'MANAGED',
        'MANAGED_SHALLOW_CLONE',
        'EXTERNAL_SHALLOW_CLONE'
    ),
    lower(table_type),
    NULL
    ) AS databricks_table_type
FROM `system`.`information_schema`.`tables`
WHERE table_catalog = 'walmart'
    AND table_schema = 'dbt_schema';

-- created_at: 2026-12-30T02:08:41.927215780+00:00
-- finished_at: 2026-12-30T02:08:42.209376877+00:00
-- elapsed: 282ms
-- outcome: success
-- dialect: databricks
-- node_id: model.walmart_project.test
-- query_id: 01f203f5-ef62-1ab6-869c-20b97a8b017b
-- desc: get_relation adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "invocation_id": "01a2c4b4-d1b9-7642-a489-6c27a0fa840a", "node_id": "model.walmart_project.test", "profile_name": "walmart_project", "target_name": "dev"} */
DESCRIBE TABLE EXTENDED `walmart`.`dbt_schema`.`test` AS JSON;

-- created_at: 2026-12-30T02:08:42.220489450+00:00
-- finished_at: 2026-12-30T02:08:43.401486154+00:00
-- elapsed: 1.2s
-- outcome: success
-- dialect: databricks
-- node_id: model.walmart_project.test
-- query_id: 01f203f5-ef8d-1c05-8868-a2f1575aec3d
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "invocation_id": "01a2c4b4-d1b9-7642-a489-6c27a0fa840a", "node_id": "model.walmart_project.test", "profile_name": "walmart_project", "target_name": "dev"} */
create or replace view `walmart`.`dbt_schema`.`test`
  
  as (
    SELECT * FROM walmart.bronze.customers
  );

-- created_at: 2026-12-30T02:08:43.409507580+00:00
-- finished_at: 2026-12-30T02:08:43.868825237+00:00
-- elapsed: 459ms
-- outcome: success
-- dialect: databricks
-- node_id: model.walmart_project.stores_t
-- query_id: 01f203f5-f044-13fb-a686-dd3eef5a40ad
-- desc: get_relation adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "invocation_id": "01a2c4b4-d1b9-7642-a489-6c27a0fa840a", "node_id": "model.walmart_project.stores_t", "profile_name": "walmart_project", "target_name": "dev"} */
DESCRIBE TABLE EXTENDED `walmart`.`silver_t`.`stores_t` AS JSON;

-- created_at: 2026-12-30T02:08:43.872375593+00:00
-- finished_at: 2026-12-30T02:08:44.307993280+00:00
-- elapsed: 435ms
-- outcome: success
-- dialect: databricks
-- node_id: model.walmart_project.stores_t
-- query_id: 01f203f5-f089-1202-bc1a-9982acf64b85
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "invocation_id": "01a2c4b4-d1b9-7642-a489-6c27a0fa840a", "node_id": "model.walmart_project.stores_t", "profile_name": "walmart_project", "target_name": "dev"} */
SELECT
    table_catalog,
    table_schema,
    table_name,
    filter_name,
    target_columns
  FROM `walmart`.`information_schema`.`row_filters`
  WHERE table_catalog = 'walmart'
    AND table_schema = 'silver_t'
    AND table_name = 'stores_t';

-- created_at: 2026-12-30T02:08:44.314251478+00:00
-- finished_at: 2026-12-30T02:08:48.594826069+00:00
-- elapsed: 4.3s
-- outcome: success
-- dialect: databricks
-- node_id: model.walmart_project.stores_t
-- query_id: 01f203f5-f0cc-1bb9-8db3-b49a9ad25711
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "invocation_id": "01a2c4b4-d1b9-7642-a489-6c27a0fa840a", "node_id": "model.walmart_project.stores_t", "profile_name": "walmart_project", "target_name": "dev"} */
create or replace table `walmart`.`silver_t`.`stores_t`
      
      
    
      using delta
    
  
      
      
      
      
      
      
      
      
      as
      SELECT
    *, 
    current_timestamp() AS processed_at
FROM 
    `walmart`.`bronze`.`stores`;

-- created_at: 2026-12-30T02:08:48.599471341+00:00
-- finished_at: 2026-12-30T02:08:49.025795583+00:00
-- elapsed: 426ms
-- outcome: success
-- dialect: databricks
-- node_id: model.walmart_project.products_t
-- query_id: 01f203f5-f35a-167d-ad4a-6e7f9dc3070c
-- desc: get_relation adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "invocation_id": "01a2c4b4-d1b9-7642-a489-6c27a0fa840a", "node_id": "model.walmart_project.products_t", "profile_name": "walmart_project", "target_name": "dev"} */
DESCRIBE TABLE EXTENDED `walmart`.`silver_t`.`products_t` AS JSON;

-- created_at: 2026-12-30T02:08:49.029493440+00:00
-- finished_at: 2026-12-30T02:08:49.368092814+00:00
-- elapsed: 338ms
-- outcome: success
-- dialect: databricks
-- node_id: model.walmart_project.products_t
-- query_id: 01f203f5-f39c-17b6-93e1-473e4f4221ed
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "invocation_id": "01a2c4b4-d1b9-7642-a489-6c27a0fa840a", "node_id": "model.walmart_project.products_t", "profile_name": "walmart_project", "target_name": "dev"} */
SELECT
    table_catalog,
    table_schema,
    table_name,
    filter_name,
    target_columns
  FROM `walmart`.`information_schema`.`row_filters`
  WHERE table_catalog = 'walmart'
    AND table_schema = 'silver_t'
    AND table_name = 'products_t';

-- created_at: 2026-12-30T02:08:49.374239710+00:00
-- finished_at: 2026-12-30T02:08:51.465504283+00:00
-- elapsed: 2.1s
-- outcome: success
-- dialect: databricks
-- node_id: model.walmart_project.products_t
-- query_id: 01f203f5-f3d0-1ad0-9d2a-f8c23b92bc69
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "invocation_id": "01a2c4b4-d1b9-7642-a489-6c27a0fa840a", "node_id": "model.walmart_project.products_t", "profile_name": "walmart_project", "target_name": "dev"} */
create or replace table `walmart`.`silver_t`.`products_t`
      
      
    
      using delta
    
  
      
      
      
      
      
      
      
      
      as
      SELECT
    *, 
    current_timestamp() AS processed_at
FROM 
    `walmart`.`bronze`.`products`;

-- created_at: 2026-12-30T02:08:51.475716542+00:00
-- finished_at: 2026-12-30T02:08:51.919245650+00:00
-- elapsed: 443ms
-- outcome: success
-- dialect: databricks
-- node_id: model.walmart_project.orders_t
-- query_id: 01f203f5-f511-1b88-ab2a-7f7a0a3c6711
-- desc: get_relation adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "invocation_id": "01a2c4b4-d1b9-7642-a489-6c27a0fa840a", "node_id": "model.walmart_project.orders_t", "profile_name": "walmart_project", "target_name": "dev"} */
DESCRIBE TABLE EXTENDED `walmart`.`silver_t`.`orders_t` AS JSON;

-- created_at: 2026-12-30T02:08:51.926996970+00:00
-- finished_at: 2026-12-30T02:08:52.279800465+00:00
-- elapsed: 352ms
-- outcome: success
-- dialect: databricks
-- node_id: model.walmart_project.orders_t
-- query_id: 01f203f5-f555-1c36-bd12-020ffb799631
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "invocation_id": "01a2c4b4-d1b9-7642-a489-6c27a0fa840a", "node_id": "model.walmart_project.orders_t", "profile_name": "walmart_project", "target_name": "dev"} */
SELECT
    table_catalog,
    table_schema,
    table_name,
    filter_name,
    target_columns
  FROM `walmart`.`information_schema`.`row_filters`
  WHERE table_catalog = 'walmart'
    AND table_schema = 'silver_t'
    AND table_name = 'orders_t';

-- created_at: 2026-12-30T02:08:52.285242850+00:00
-- finished_at: 2026-12-30T02:08:54.394244892+00:00
-- elapsed: 2.1s
-- outcome: success
-- dialect: databricks
-- node_id: model.walmart_project.orders_t
-- query_id: 01f203f5-f58d-1215-a527-4f1cf4a6d739
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "invocation_id": "01a2c4b4-d1b9-7642-a489-6c27a0fa840a", "node_id": "model.walmart_project.orders_t", "profile_name": "walmart_project", "target_name": "dev"} */
create or replace table `walmart`.`silver_t`.`orders_t`
      
      
    
      using delta
    
  
      
      
      
      
      
      
      
      
      as
      SELECT
    *, 
    current_timestamp() AS processed_at
FROM 
    `walmart`.`bronze`.`orders`;

-- created_at: 2026-12-30T02:08:54.400886195+00:00
-- finished_at: 2026-12-30T02:08:54.789168141+00:00
-- elapsed: 388ms
-- outcome: success
-- dialect: databricks
-- node_id: model.walmart_project.employees_t
-- query_id: 01f203f5-f6d1-19ec-9d32-3dabfd14c191
-- desc: get_relation adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "invocation_id": "01a2c4b4-d1b9-7642-a489-6c27a0fa840a", "node_id": "model.walmart_project.employees_t", "profile_name": "walmart_project", "target_name": "dev"} */
DESCRIBE TABLE EXTENDED `walmart`.`silver_t`.`employees_t` AS JSON;

-- created_at: 2026-12-30T02:08:54.792951800+00:00
-- finished_at: 2026-12-30T02:08:55.089240414+00:00
-- elapsed: 296ms
-- outcome: success
-- dialect: databricks
-- node_id: model.walmart_project.employees_t
-- query_id: 01f203f5-f70d-1af8-8761-2c2251448628
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "invocation_id": "01a2c4b4-d1b9-7642-a489-6c27a0fa840a", "node_id": "model.walmart_project.employees_t", "profile_name": "walmart_project", "target_name": "dev"} */
SELECT
    table_catalog,
    table_schema,
    table_name,
    filter_name,
    target_columns
  FROM `walmart`.`information_schema`.`row_filters`
  WHERE table_catalog = 'walmart'
    AND table_schema = 'silver_t'
    AND table_name = 'employees_t';

-- created_at: 2026-12-30T02:08:55.096363225+00:00
-- finished_at: 2026-12-30T02:08:57.057890565+00:00
-- elapsed: 2.0s
-- outcome: success
-- dialect: databricks
-- node_id: model.walmart_project.employees_t
-- query_id: 01f203f5-f739-120b-aebe-006460d68eb2
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "invocation_id": "01a2c4b4-d1b9-7642-a489-6c27a0fa840a", "node_id": "model.walmart_project.employees_t", "profile_name": "walmart_project", "target_name": "dev"} */
create or replace table `walmart`.`silver_t`.`employees_t`
      
      
    
      using delta
    
  
      
      
      
      
      
      
      
      
      as
      SELECT
    *, 
    current_timestamp() AS processed_at
FROM 
    `walmart`.`bronze`.`employees`;

-- created_at: 2026-12-30T02:08:57.073535008+00:00
-- finished_at: 2026-12-30T02:08:57.325762035+00:00
-- elapsed: 252ms
-- outcome: success
-- dialect: databricks
-- node_id: model.walmart_project.customers_t
-- query_id: 01f203f5-f866-1dca-bf3f-b82dc7a1f02b
-- desc: get_relation adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "invocation_id": "01a2c4b4-d1b9-7642-a489-6c27a0fa840a", "node_id": "model.walmart_project.customers_t", "profile_name": "walmart_project", "target_name": "dev"} */
DESCRIBE TABLE EXTENDED `walmart`.`silver_t`.`customers_t` AS JSON;

-- created_at: 2026-12-30T02:08:57.329118387+00:00
-- finished_at: 2026-12-30T02:08:57.656306081+00:00
-- elapsed: 327ms
-- outcome: success
-- dialect: databricks
-- node_id: model.walmart_project.customers_t
-- query_id: 01f203f5-f890-1030-96b4-03e6cd34d5a6
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "invocation_id": "01a2c4b4-d1b9-7642-a489-6c27a0fa840a", "node_id": "model.walmart_project.customers_t", "profile_name": "walmart_project", "target_name": "dev"} */
SELECT
    table_catalog,
    table_schema,
    table_name,
    filter_name,
    target_columns
  FROM `walmart`.`information_schema`.`row_filters`
  WHERE table_catalog = 'walmart'
    AND table_schema = 'silver_t'
    AND table_name = 'customers_t';

-- created_at: 2026-12-30T02:08:57.662098171+00:00
-- finished_at: 2026-12-30T02:08:59.578007696+00:00
-- elapsed: 1.9s
-- outcome: success
-- dialect: databricks
-- node_id: model.walmart_project.customers_t
-- query_id: 01f203f5-f8c1-1a4c-a8f4-664404ce476e
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "invocation_id": "01a2c4b4-d1b9-7642-a489-6c27a0fa840a", "node_id": "model.walmart_project.customers_t", "profile_name": "walmart_project", "target_name": "dev"} */
create or replace table `walmart`.`silver_t`.`customers_t`
      
      
    
      using delta
    
  
      
      
      
      
      
      
      
      
      as
      SELECT
    *, 
    current_timestamp() AS processed_at
FROM 
    `walmart`.`bronze`.`customers`;

-- created_at: 2026-12-30T02:08:59.586299925+00:00
-- finished_at: 2026-12-30T02:08:59.977571916+00:00
-- elapsed: 391ms
-- outcome: success
-- dialect: databricks
-- node_id: model.walmart_project.order_items_t
-- query_id: 01f203f5-f9e6-1918-b797-e3f11306a136
-- desc: get_relation adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "invocation_id": "01a2c4b4-d1b9-7642-a489-6c27a0fa840a", "node_id": "model.walmart_project.order_items_t", "profile_name": "walmart_project", "target_name": "dev"} */
DESCRIBE TABLE EXTENDED `walmart`.`silver_t`.`order_items_t` AS JSON;

-- created_at: 2026-12-30T02:08:59.985548140+00:00
-- finished_at: 2026-12-30T02:09:00.283969685+00:00
-- elapsed: 298ms
-- outcome: success
-- dialect: databricks
-- node_id: model.walmart_project.order_items_t
-- query_id: 01f203f5-fa24-1e82-8802-12565e8331a0
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "invocation_id": "01a2c4b4-d1b9-7642-a489-6c27a0fa840a", "node_id": "model.walmart_project.order_items_t", "profile_name": "walmart_project", "target_name": "dev"} */
SELECT
    table_catalog,
    table_schema,
    table_name,
    filter_name,
    target_columns
  FROM `walmart`.`information_schema`.`row_filters`
  WHERE table_catalog = 'walmart'
    AND table_schema = 'silver_t'
    AND table_name = 'order_items_t';

-- created_at: 2026-12-30T02:09:00.292260114+00:00
-- finished_at: 2026-12-30T02:09:02.222964563+00:00
-- elapsed: 1.9s
-- outcome: success
-- dialect: databricks
-- node_id: model.walmart_project.order_items_t
-- query_id: 01f203f5-fa52-10ec-80ab-bb26771519ad
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "invocation_id": "01a2c4b4-d1b9-7642-a489-6c27a0fa840a", "node_id": "model.walmart_project.order_items_t", "profile_name": "walmart_project", "target_name": "dev"} */
create or replace table `walmart`.`silver_t`.`order_items_t`
      
      
    
      using delta
    
  
      
      
      
      
      
      
      
      
      as
      SELECT
    *, 
    current_timestamp() AS processed_at
FROM 
    `walmart`.`bronze`.`order_items`;

