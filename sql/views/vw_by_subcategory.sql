create view vw_by_subcategory as (
select 
Category,
sub_category,
round(sum(Sales),2) as total_sales,
round(sum(profit),2) as total_profit,
round(avg(discount)*100,1) as avg_discount,
round(sum(profit) / sum(sales) * 100,1) as margin
from orders
group by Category,
Sub_Category
)