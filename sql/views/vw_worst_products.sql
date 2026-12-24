create view vw_worst_products as(
select 
top 10
Product_Name,
Sub_Category,
sum(Quantity) as total_quantity_sold,
round(sum(Sales),2) as total_sales,
round(sum(profit),2) as total_profit,
round(avg(discount)* 100,1) as avg_discount
from orders
group by Product_Name,
Sub_Category
having round(sum(profit),2) < 0
order by total_profit
)