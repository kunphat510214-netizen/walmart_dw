select
    s.row_id,
    s.order_id,
    od.date_key as order_date_key,
    sd.date_key as ship_date_key,
    p.product_key,
    c.customer_key,
    l.location_key,
    sh.shipping_key,
    s.order_quantity,
    s.unit_price,
    s.discount,
    s.sales,
    s.profit,
    s.shipping_cost,
    s.number_of_records
from {{ ref('stg_walmart_raw') }} s
left join {{ ref('dim_date') }} od
    on s.order_date = od.date
left join {{ ref('dim_date') }} sd
    on s.ship_date = sd.date
left join {{ ref('dim_product') }} p
    on s.product_name = p.product_name
    and s.product_category = p.product_category
    and s.product_sub_category = p.product_sub_category
    and s.product_container = p.product_container
    and s.product_base_margin is not distinct from p.product_base_margin
left join {{ ref('dim_customer') }} c
    on s.customer_name = c.customer_name
    and s.customer_segment = c.customer_segment
    and s.customer_age is not distinct from c.customer_age
left join {{ ref('dim_location') }} l
    on s.city = l.city
    and s.state = l.state
    and s.region = l.region
    and s.zip_code is not distinct from l.zip_code
left join {{ ref('dim_shipping') }} sh
    on s.ship_mode = sh.ship_mode
    and s.order_priority = sh.order_priority
