select top 5 * from swiggy_data

-- data Visualisation 
-- Null check 
select 
	sum(case when state is null then 1 else 0 end ) as state_null, 
	sum(case when city is null then 1 else 0 end  ) as city_null,
	sum(case when order_date is null then 1 else 0 end ) as order_nul ,
	sum(case when restaurant_Name is null then 1 else 0 end  ) as restaurant_null,
	sum(case when location is null then 1 else 0 end  ) as restauraent_null,
	sum(case when category is null then 1 else 0 end  ) as category_null,
	sum(case when dish_name is null then 1 else 0 end ) as dishname_null,
	sum(case when Price_INR is null then 1 else 0 end ) as price_inr_null ,
	sum(case when rating is null then 1 else 0 end ) as rating_null,
	sum(case when rating_count is null then 1 else 0 end  ) as rating_null 
from swiggy_data

-- empty String
select * 
from swiggy_data
where state = '' or city = '' or 
Order_Date = '' or 
Restaurant_Name = '' or 
Location = '' or 
Category = '' or 
Dish_Name = '' or 
Price_INR = '' or 
Rating = '' or 
Rating_Count = ''


--Duplicate Detection
select 
state , city , order_date , restaurant_name , location ,category ,  dish_name , price_inr , rating, rating_count , count(*) as count_values
from swiggy_data
group by state , city , order_date , restaurant_name , location ,category ,  dish_name , price_inr , rating, rating_count


--Duplicate Removal
with cte as (select * , 
row_number() over (partition by state , city , order_date , restaurant_name , location ,category ,
dish_name , price_inr , rating, rating_count order by (select null)) as rnd
from swiggy_data )
delete  
from cte 
where rnd > 1 

-- data Modeling 
create table dim_date(
date_id int IDENTITY(1,1) PRIMARY KEY,
Full_date date ,
year int,
month int,
month_name varchar(50),
Quater int,
day int,
week int)

-- dim_location
CREATE TABLE dim_location (
    location_id INT IDENTITY(1,1) PRIMARY KEY,
    State VARCHAR(100),
    City VARCHAR(100),
    Location VARCHAR(200)
);

--dim_category
CREATE TABLE dim_category (
    category_id INT IDENTITY(1,1) PRIMARY KEY,
    Category VARCHAR(200)
);

--dim_dish
CREATE TABLE dim_dish (
    dish_id INT IDENTITY(1,1) PRIMARY KEY,
    Dish_Name VARCHAR(200)
);

CREATE TABLE dim_restaurant (
    restaurant_id INT IDENTITY(1,1) PRIMARY KEY,
    Restaurant_Name VARCHAR(200)
);

-- FACT TABLE
CREATE TABLE fact_swiggy_orders (
    order_id INT IDENTITY(1,1) PRIMARY KEY,

    date_id INT,
    Price_INR DECIMAL(10,2),
    Rating DECIMAL(4,2),
    Rating_Count INT,

    location_id INT,
    restaurant_id INT,
    category_id INT,
    dish_id INT,

    FOREIGN KEY (date_id) REFERENCES dim_date(date_id),
    FOREIGN KEY (location_id) REFERENCES dim_location(location_id),
    FOREIGN KEY (restaurant_id) REFERENCES dim_restaurant(restaurant_id),
    FOREIGN KEY (category_id) REFERENCES dim_category(category_id),
    FOREIGN KEY (dish_id) REFERENCES dim_dish(dish_id)
);

--dim_date
INSERT INTO dim_date (Full_Date, Year, Month, Month_Name, Quarter, Day, Week)
SELECT DISTINCT
    Order_Date,
    YEAR(Order_Date),
    MONTH(Order_Date),
    DATENAME(MONTH, Order_Date),
    DATEPART(QUARTER, Order_Date),
    DAY(Order_Date),
    DATEPART(WEEK, Order_Date)
FROM swiggy_data
WHERE Order_Date IS NOT NULL;
select * from swiggy_data
select * from dim_location 
--dim location 
insert into dim_location ( State , City, Location)
select DISTINCT 
    state,
    city,
    location
    from swiggy_data

select * from dim_restaurant
--dim resturant
insert into dim_restaurant( Restaurant_Name)
select DISTINCT
    Restaurant_Name
    from swiggy_data

  select * from dim_category
--dim category 
insert into dim_category(Category)
select DISTINCT 
category
from swiggy_data
select * from dim_dish 
-- dim dish 
insert into dim_dish(Dish_Name)
select DISTINCT
dish_name 
from swiggy_data

select * from swiggy_data

-- fact tabLe 
insert into fact_swiggy_orders( date_id , Price_INR, Rating,Rating_Count,location_id,restaurant_id,category_id,dish_id)
select dd.date_id, sd.price_inr, sd.rating, sd.rating_count,dl.location_id,dr.restaurant_id,dc.category_id,dsh.dish_id
from swiggy_data as sd 

--join date 
join dim_date as dd 
on dd.Full_date = sd.Order_Date

-- join location 
join dim_location as dl 
on dl.State =sd.State
and dl.City = sd.City
and dl.location = sd.location 

-- resturant id 
join dim_restaurant as dr 
on dr.Restaurant_Name = sd.Restaurant_Name
--dim Category
join dim_category as dc 
on dc.Category = sd.Category
--dim dish 
join dim_dish as dsh
on dsh.dish_id = sd.Dish_Name

---Top 10 cities by order volume
select top 10
c.city ,
count(f.order_id) as total_order_by_city
from fact_swiggy_orders as f 
join dim_location as c 
on f.location_id = c.location_id
group by c.City
order by count(*) desc 

--Revenue contribution by states
select l.city,
sum(Price_INR) as sum_revenue
from fact_swiggy_orders as f 
join dim_location as l
on f.location_id = l.location_id
group by l.City
order by sum(Price_INR) desc

--Top 10 restaurants by orders
select top 10  r.restaurant_name,
count(order_id) as total_order
from fact_swiggy_orders as f 
join dim_restaurant as r
on f.restaurant_id = r.restaurant_id
group by r.restaurant_name
order by count(order_id) desc 

-- top  categories (Indian, Chinese, etc.)
select top 10  c.Category,
count(order_id) as total_order
from fact_swiggy_orders as f 
join dim_category as c 
on f.category_id = c.category_id
group by c.Category
order by count(order_id) desc 

-- Most Ordered Dishes
SELECT
    d.dish_name,
    COUNT(*) AS order_count
FROM fact_swiggy_orders f
JOIN dim_dish d ON f.dish_id = d.dish_id
GROUP BY d.dish_name
ORDER BY order_count DESc

-- Cuisine Performance (Orders + Avg Rating)
SELECT
    c.category,
    COUNT(*) AS total_orders,
    AVG(CAST(f.rating AS FLOAT)) AS avg_rating
FROM fact_swiggy_orders f
JOIN dim_category c ON f.category_id = c.category_id
GROUP BY c.category
ORDER BY total_orders DESc