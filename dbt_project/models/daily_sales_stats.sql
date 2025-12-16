-- このSQLの結果がそのままテーブルになります
select
    order_date,
    count(order_id) as total_orders,
    sum(amount) as total_revenue
from {{ source('raw_data', 'orders') }} -- sources.ymlを参照
group by 1