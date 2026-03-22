select * from sales_data;

--Basic metrics
Select round(sum("Sales")::numeric,2) as total_revenue,
	   count(distinct"Order ID") as total_orders,
	   round(avg("Sales")::numeric,2) as average_order_value,
	   round(sum("Profit")::numeric,2) as Total_Profit
from sales_data;

--Top 10 products by revenue with profits:
select "Product Name",round(sum("Sales")::numeric,2) as total_sales,
		round(sum("Profit")::numeric,2) as total_profit
from sales_data
group by "Product Name"
order by total_sales desc
limit 10;

--Sales by region(with profit margin):

select "Region",round(sum("Sales")::numeric,2) as total_sales,
		round(sum("Profit")::numeric,2) as total_profit,
		count(distinct "Order ID") as total_orders,
		round(sum("Profit"::numeric)/sum("Sales"::numeric)*100,1) as profit_margin
from sales_data
group by "Region"
order by total_sales desc;

--Sales by state
select "Region","State",
		round(sum("Sales")::numeric,2) as total_sales,
		round(sum("Profit")::numeric,2) as total_profit,
		round(sum("Profit"::numeric)/sum("Sales"::numeric)*100,1) as profit_margin
from sales_data
group by "Region","State"
order by "Region",total_sales desc;

--Underperforming states:
select "State","Region",
		round(sum("Sales")::numeric,2) as total_sales,
		round(sum("Profit")::numeric,2) as total_profit
from sales_data
group by "State","Region"
having sum("Profit")<0
order by total_profit asc;

--region vs category matrix
WITH region_category AS (
  SELECT "Region", "Category",
         ROUND(SUM("Sales"::numeric), 2) AS total_sales,
         ROUND(SUM("Profit"::numeric), 2) AS total_profit
  FROM sales_data
  GROUP BY "Region", "Category"
)
SELECT "Region",
       MAX(CASE WHEN "Category" = 'Furniture'       THEN total_sales END) AS furniture_sales,
       MAX(CASE WHEN "Category" = 'Office Supplies' THEN total_sales END) AS office_supplies_sales,
       MAX(CASE WHEN "Category" = 'Technology'      THEN total_sales END) AS technology_sales
FROM region_category
GROUP BY "Region"
ORDER BY "Region";

--regional ranking 
select "Region","State",
		round(sum("Sales"::numeric),2) as total_sales,
		rank() over(partition by "Region"
		order by sum("Sales"::numeric) desc) as rank_within_region
from sales_data
group by "Region","State"
order by "Region",rank_within_region;


