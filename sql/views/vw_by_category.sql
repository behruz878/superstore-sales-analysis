create view vw_by_category as (
select 
category,
round(sum(sales),2) as total_sales,
round(sum(profit),2) as total_profit,
round(sum(profit) / sum(sales)*100,1) as margin
from orders
group by category
)