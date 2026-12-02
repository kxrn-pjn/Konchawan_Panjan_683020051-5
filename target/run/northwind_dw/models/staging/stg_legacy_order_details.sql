
  
  create view "northwind_dw"."main_staging"."stg_legacy_order_details__dbt_tmp" as (
    select
'legacy'      as source_system,
id             as order_id,                                        
employee_id,                         
customer_id,                      
order_date,                    
shipped_date,                
shipper_id,
cast(order_date as date) as order_date,
cast(shipped_date as date) as shipped_date, 
cast(paid_date as date) as paid_date,               
ship_name,                 
ship_address,         
ship_city,                                  
ship_state_province,                         
ship_zip_postal_code,                      
ship_country_region,      
shipping_fee,                                
taxes,                   
payment_type,              
paid_date,                  
notes,                               
tax_rate,                         
tax_status_id                     
status_id            as order_status_id,
from "northwind_dw"."raw"."legacy_order_details"
  );
