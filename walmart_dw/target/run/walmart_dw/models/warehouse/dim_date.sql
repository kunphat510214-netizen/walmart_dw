
    

    create  table
      "walmart"."warehouse"."dim_date__dbt_tmp"
  
    
    as (
      with all_dates as (
    select order_date as full_date from "walmart"."staging"."stg_walmart_raw"
    union
    select ship_date as full_date from "walmart"."staging"."stg_walmart_raw"
)
select
    row_number() over (order by full_date) as date_key,
    full_date as date,
    extract(year from full_date)::integer as year,
    extract(quarter from full_date)::integer as quarter,
    extract(month from full_date)::integer as month,
    strftime(full_date, '%B') as month_name,
    extract(day from full_date)::integer as day,
    strftime(full_date, '%A') as day_of_week
from all_dates
order by full_date
    );
    
  