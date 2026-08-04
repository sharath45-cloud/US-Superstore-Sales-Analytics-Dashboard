select*from superstore_sales_data;

select region,
count(*) as Total_Sales
from superstore_sales_data group by region
order by  Total_Sales desc;

---over all business summary
select 
    count(distinct order_id) as total_orders,
    count(*) as total_items_sold,
    round(sum(sales)::numeric, 2) as total_sales,
    round(avg(sales)::numeric, 2) as avg_sales_per_item
from superstore_sales_data;


--top 5 states
select 
    state,
    round(sum(sales)::numeric, 2) as total_sales
from superstore_sales_data
group by state
order by total_sales desc
limit 5;


---region wise total sales
select 
    region,
    count(distinct order_id) as total_orders,
    round(sum(sales)::numeric, 2) as total_sales
from superstore_sales_data
group by region
order by total_sales desc;

--bottom 5 states (low sales)
select 
    state,
    round(sum(sales)::numeric, 2) as total_sales
from superstore_sales_data
group by state
order by total_sales asc
limit 5;


--category & sub-category wise sales
select 
    category,
    sub_category,
    count(*) as items_sold,
    round(sum(sales)::numeric, 2) as total_sales
from superstore_sales_data
group by category, sub_category
order by category, total_sales desc;


---top 10 products
select 
    product_name,
    category,
    round(sum(sales)::numeric, 2) as total_sales
from superstore_sales_data
group by product_name, category
order by total_sales desc
limit 10;


---segment wise sales
select 
    segment,
    count(distinct customer_id) as total_customers,
    count(distinct order_id) as total_orders,
    round(sum(sales)::numeric, 2) as total_sales
from superstore_sales_data
group by segment
order by total_sales desc;

---ship mode preference
select 
    ship_mode,
    count(distinct order_id) as total_orders,
    round(sum(sales)::numeric, 2) as total_sales
from superstore_sales_data
group by ship_mode
order by total_orders desc;

---top 10 customers
select 
    customer_name,
    segment,
    count(distinct order_id) as total_orders,
    round(sum(sales)::numeric, 2) as total_sales
from superstore_sales_data
group by customer_name, segment
order by total_sales desc
limit 10;

---yearly sales trend
select 
    extract(year from to_date(order_date, 'dd-mm-yyyy')) as sales_year,
    count(distinct order_id) as total_orders,
    round(sum(sales)::numeric, 2) as total_sales
from superstore_sales_data
group by sales_year
order by sales_year asc;