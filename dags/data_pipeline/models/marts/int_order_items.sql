select
    line_items.order_line_key,
    line_items.part_key,
    line_items.line_number,
    orders.order_key,
    orders.customer_key,
    orders.order_date,
    line_items.extended_price,
    {{ discounted_price('line_items.extended_price','line_items.DISCOUNT_PERCENTAGE') }} discounted_amount
from 
    {{ ref('stg_tpch_orders') }} as orders
join
    {{ ref('stg_tpch_lineitems') }} as line_items
on 
    orders.order_key = line_items.order_key
order by
    orders.order_date