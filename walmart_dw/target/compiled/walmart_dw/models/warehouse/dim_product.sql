select
    row_number() over (order by product_name, product_category, product_sub_category, product_container, product_base_margin) as product_key,
    product_name,
    product_category,
    product_sub_category,
    product_container,
    product_base_margin
from (
    select distinct
        product_name,
        product_category,
        product_sub_category,
        product_container,
        product_base_margin
    from "walmart"."staging"."stg_walmart_raw"
)