
    

    create  table
      "walmart"."warehouse"."dim_location__dbt_tmp"
  
    
    as (
      select
    row_number() over (order by city, state, region, zip_code) as location_key,
    city,
    state,
    region,
    zip_code
from (
    select distinct
        city,
        state,
        region,
        zip_code
    from "walmart"."staging"."stg_walmart_raw"
)
    );
    
  