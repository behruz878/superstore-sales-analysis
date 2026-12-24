create view vw_by_discount as (
select 
case when Discount = 0 then 'No discount'
     when Discount <= 0.2 then 'Up to 20%'
     when Discount <= 0.4 then '21-40%'
     else 'Over 40%'
     end as discount_bands,
count(*) as total_orders,
round(sum(Sales),2) as total_sales,
round(sum(profit),2) as total_profit,
round(sum(profit) / sum(sales) * 100,1) as margin,
min(Discount) as sort_order
from orders
group by 
case when Discount = 0 then 'No discount'
     when Discount <= 0.2 then 'Up to 20%'
     when Discount <= 0.4 then '21-40%'
     else 'Over 40%' end)