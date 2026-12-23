
  
  create view "walmart"."staging"."stg_walmart_raw__dbt_tmp" as (
    select
    "Row ID" as row_id,
    "Order ID" as order_id,
    cast("Order Date" as date) as order_date,
    cast("Ship Date" as date) as ship_date,
    "Order Priority" as order_priority,
    "Ship Mode" as ship_mode,
    "Customer Name" as customer_name,
    "Customer Segment" as customer_segment,
    "Customer Age" as customer_age,
    "City" as city,
    "State" as state,
    "Region" as region,
    "Zip Code" as zip_code,
    "Product Name" as product_name,
    "Product Category" as product_category,
    "Product Sub-Category" as product_sub_category,
    "Product Container" as product_container,
    "Product Base Margin" as product_base_margin,
    "Order Quantity" as order_quantity,
    "Unit Price" as unit_price,
    "Discount" as discount,
    "Sales" as sales,
    "Profit" as profit,
    "Shipping Cost" as shipping_cost,
    "Number of Records" as number_of_records
from "walmart"."raw"."raw_data"
  );
