-- Part E.4 - Customers with the highest total spending (Kaggle Practice 10, Q4)
select
    c.customer_id,
    c.customer_name,
    c.region,
    count(*)            as num_orders,
    sum(f.total_amount) as total_spending
from {{ ref('fact_sales') }}   f
join {{ ref('dim_customer') }} c on f.customer_id = c.customer_id
group by 1, 2, 3
order by total_spending desc
limit 10
