
    

    create  table
      "walmart"."warehouse"."dim_shipping__dbt_tmp"
  
    
    as (
      select
    row_number() over (order by ship_mode, order_priority) as shipping_key,
    ship_mode,
    order_priority
from (
    select distinct
        ship_mode,
        order_priority
    from "walmart"."staging"."stg_walmart_raw"
)
    );
    
  