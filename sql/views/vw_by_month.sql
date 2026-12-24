create view vw_by_month as(
select
DATEFROMPARTS(year(Order_date),month(Order_date),1) as order_month,
round(sum(sales),2) as total_sales,
round(sum(profit),2) as total_profit
from orders
group by DATEFROMPARTS(year(Order_date),month(Order_date),1)
)