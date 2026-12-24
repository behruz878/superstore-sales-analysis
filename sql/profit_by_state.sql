select 
state,
round(sum(Sales),2) as total_sales,
round(sum(Profit),2) as total_profit,
round(sum(Profit) / sum(Sales)* 100,1) as Margin,
round(avg(Discount)*100,1) as avg_discount
from orders 
group by State
having round(sum(Profit),2) < 0
order by total_profit

select round(avg(Discount)*100,1) as avg_discount from orders 