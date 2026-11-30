-- Part E.2 - Top 5 best-selling products per category (Kaggle Practice 10, Q2)
-- best-selling = highest total quantity; window function ROW_NUMBER()
select
    category,
    product_name,
    total_qty,
    rank_in_category
from (
    select
        p.category,
        p.product_name,
        sum(f.quantity) as total_qty,
        row_number() over (
            partition by p.category
            order by sum(f.quantity) desc
        ) as rank_in_category
    from {{ ref('fact_sales') }}  f
    join {{ ref('dim_product') }} p on f.product_id = p.product_id
    group by p.category, p.product_name
) t
where rank_in_category <= 5
order by category, rank_in_category
