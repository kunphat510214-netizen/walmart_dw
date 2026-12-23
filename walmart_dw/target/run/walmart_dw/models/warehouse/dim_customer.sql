
    

    create  table
      "walmart"."warehouse"."dim_customer__dbt_tmp"
  
    
    as (
      select
    row_number() over (order by customer_name, customer_segment, customer_age) as customer_key,
    customer_name,
    customer_segment,
    customer_age
from (
    select distinct
        customer_name,
        customer_segment,
        customer_age
    from "walmart"."staging"."stg_walmart_raw"
)
    );
    
  