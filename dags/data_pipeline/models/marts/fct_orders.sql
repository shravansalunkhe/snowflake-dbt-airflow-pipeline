select
    order_items.*,
    order_item_summary.gross_item_sales_amount,
    order_item_summary.item_discounted_amount
from 
    {{ ref('stg_tpch_orders') }} as order_items
join
    {{ ref('int_order_items_summary') }} as order_item_summary
on 
    order_items.order_key = order_item_summary.order_key
order by 
    order_items.order_key