create database coffee_shop_sales_db;
use coffee_shop_sales_db;
select * from coffee_shop_sales;

DESCRIBE coffee_shop_sales;

-- CLEANING_data
SET SQL_SAFE_UPDATES = 1;

UPDATE coffee_shop_sales
SET transaction_date = str_to_date(transaction_date, '%d-%m-%Y');

ALTER TABLE coffee_shop_sales
MODIFY COLUMN transaction_date DATE;

UPDATE coffee_shop_sales
SET transaction_time = str_to_date(transaction_time, '%H:%i:%s');

ALTER TABLE coffee_shop_sales
MODIFY COLUMN transaction_time TIME;

DESCRIBE coffee_shop_sales;

ALTER TABLE coffee_shop_sales
CHANGE COLUMN ï»¿transaction_id transaction_id INT;

-- QUERY

SELECT MONTH(transaction_date), SUM(transaction_qty*unit_price) AS Total_Sales
FROM coffee_shop_sales
group by MONTH(transaction_date);

-- percent increase in sale 
SELECT 
    MONTH(transaction_date) AS month,
    ROUND(SUM(unit_price * transaction_qty)) AS total_sales,
    (SUM(unit_price * transaction_qty) - LAG(SUM(unit_price * transaction_qty), 1)
    OVER (ORDER BY MONTH(transaction_date))) / LAG(SUM(unit_price * transaction_qty), 1) 
    OVER (ORDER BY MONTH(transaction_date)) * 100 AS mom_increase_percentage
FROM 
    coffee_shop_sales
WHERE 
    MONTH(transaction_date) IN (4, 5) -- for months of April and May
GROUP BY 
    MONTH(transaction_date)
ORDER BY 
    MONTH(transaction_date);


-- TOTAL ORDER IN MAY MONTH
SELECT COUNT(transaction_id) as total_order
FROM coffee_shop_sales
WHERE MONTH(transaction_date)= 5 ;-- may month

-- MOM increase in order


SELECT 
     MONTH(transaction_date) as months,
     COUNT(transaction_id) AS total_order,
     (COUNT(transaction_id)- LAG(COUNT(transaction_id),1)
     OVER(ORDER BY  MONTH(transaction_date)))/LAG(COUNT(transaction_id),1)
     OVER(ORDER BY  MONTH(transaction_date)) * 100 as percent_increase
FROM 
	coffee_shop_sales
WHERE 
     MONTH(transaction_date) IN (4,5) -- APRIL AND MAY
GROUP BY 
     MONTH(transaction_date)
ORDER BY 
     MONTH(transaction_date);
     
-- total qty sold for each respective month

SELECT SUM(transaction_qty) as total_qty_sold
FROM coffee_shop_sales
WHERE
     MONTH(transaction_date) = 5;-- m
     
     
-- MOM INCRAESE IN QTY SOLD
SELECT
      MONTH(transaction_date) as month,
      SUM(transaction_qty) as total_qty_sold,
      (SUM(transaction_qty)- LAG(SUM(transaction_qty),1)
      OVER(ORDER BY MONTH(transaction_date)))/LAG(SUM(transaction_qty),1)
      OVER(ORDER BY MONTH(transaction_date))* 100 as percent_increase
FROM
    coffee_shop_sales
WHERE
    MONTH(transaction_date) IN (4,5)
GROUP BY 
	 MONTH(transaction_date)
ORDER BY 
     MONTH(transaction_date);


-- CALENDER HEAT MAP
SELECT
      SUM(unit_price*transaction_qty) as total_sales,
      SUM(transaction_qty) as total_qty_sold,
      COUNT(transaction_id) as total_order
FROM 
    coffee_shop_sales
WHERE 
     transaction_date ='2023-05-18';
	
-- WEEKDAYS/WEEKEND
-- WEEKENDA(SAT & SUN) & WEEKDAYS(MON TO FRI)
-- SUN-1
-- MON-2
--
--
-- SAT-7

SELECT
      CASE WHEN DAYOFWEEK(transaction_date) IN(1,7) THEN 'WEEKEND'
      ELSE 'WEEKDAYS'
      END AS day_type,
      SUM(unit_price*transaction_qty) AS total_sales
FROM 
      coffee_shop_sales
WHERE 
     MONTH(transaction_date)=2 -- feb month
GROUP BY  day_type;

-- SALES BY STORE LOCATION
SELECT store_location,
       CONCAT(ROUND(SUM(unit_price*transaction_qty)/1000,2),'k') as total_sales
FROM 
       coffee_shop_sales
WHERE 
       MONTH(transaction_date)= 6 -- may
GROUP BY 
       store_location
ORDER BY
       total_sales DESC;
       
       
-- SALES TREND OVER PERIOD
SELECT AVG(total_sales) AS average_sales
FROM (
    SELECT 
        SUM(unit_price * transaction_qty) AS total_sales
    FROM 
        coffee_shop_sales
	WHERE 
        MONTH(transaction_date) = 5  -- Filter for May
    GROUP BY 
        transaction_date
) AS internal_query;

-- daily sales for the selected month
SELECT 
    DAY(transaction_date) AS day_of_month,
    ROUND(SUM(unit_price * transaction_qty),1) AS total_sales
FROM 
    coffee_shop_sales
WHERE 
    MONTH(transaction_date) = 5  -- Filter for May
GROUP BY 
    DAY(transaction_date)
ORDER BY 
    DAY(transaction_date);
    
-- COMPARING DAILY SALES WITH AVERAGE SALES – IF GREATER THAN “ABOVE AVERAGE” and LESSER THAN “BELOW AVERAGE”
SELECT 
    day_of_month,
    CASE 
        WHEN total_sales > avg_sales THEN 'Above Average'
        WHEN total_sales < avg_sales THEN 'Below Average'
        ELSE 'Equal to Average'
    END AS sales_status,
    total_sales
FROM (
    SELECT 
        DAY(transaction_date) AS day_of_month,
        SUM(unit_price * transaction_qty) AS total_sales,
        AVG(SUM(unit_price * transaction_qty)) OVER () AS avg_sales
    FROM 
        coffee_shop_sales
    WHERE 
        MONTH(transaction_date) = 5  -- Filter for May
    GROUP BY 
        DAY(transaction_date)
) AS sales_data
ORDER BY 
    day_of_month;


-- sales by product category
SELECT 
	product_category,
	ROUND(SUM(unit_price * transaction_qty),1) as Total_Sales
FROM coffee_shop_sales
WHERE
	MONTH(transaction_date) = 5 
GROUP BY product_category
ORDER BY SUM(unit_price * transaction_qty) DESC;


-- SALES BY PRODUCTS (TOP 10)
SELECT 
	product_type,
	ROUND(SUM(unit_price * transaction_qty),1) as Total_Sales
FROM coffee_shop_sales
WHERE
	MONTH(transaction_date) = 5 
GROUP BY product_type
ORDER BY SUM(unit_price * transaction_qty) DESC
LIMIT 10;

-- SALES BY DAY | HOUR
SELECT 
    ROUND(SUM(unit_price * transaction_qty)) AS Total_Sales,
    SUM(transaction_qty) AS Total_Quantity,
    COUNT(*) AS Total_Orders
FROM 
    coffee_shop_sales
WHERE 
    DAYOFWEEK(transaction_date) = 3 -- Filter for Tuesday (1 is Sunday, 2 is Monday, ..., 7 is Saturday)
    AND HOUR(transaction_time) = 8 -- Filter for hour number 8
    AND MONTH(transaction_date) = 5; -- Filter for May (month number 5)


-- TO GET SALES FROM MONDAY TO SUNDAY FOR MONTH OF MAY
SELECT 
    CASE 
        WHEN DAYOFWEEK(transaction_date) = 2 THEN 'Monday'
        WHEN DAYOFWEEK(transaction_date) = 3 THEN 'Tuesday'
        WHEN DAYOFWEEK(transaction_date) = 4 THEN 'Wednesday'
        WHEN DAYOFWEEK(transaction_date) = 5 THEN 'Thursday'
        WHEN DAYOFWEEK(transaction_date) = 6 THEN 'Friday'
        WHEN DAYOFWEEK(transaction_date) = 7 THEN 'Saturday'
        ELSE 'Sunday'
    END AS Day_of_Week,
    ROUND(SUM(unit_price * transaction_qty)) AS Total_Sales
FROM 
    coffee_shop_sales
WHERE 
    MONTH(transaction_date) = 5 -- Filter for May (month number 5)
GROUP BY Day_of_Week;
   
-- TO GET SALES FOR ALL HOURS FOR MONTH OF MAY
SELECT 
    HOUR(transaction_time) AS Hour_of_Day,
    ROUND(SUM(unit_price * transaction_qty)) AS Total_Sales
FROM 
    coffee_shop_sales
WHERE 
    MONTH(transaction_date) = 5 -- Filter for May (month number 5)
GROUP BY 
    HOUR(transaction_time)
ORDER BY 
    HOUR(transaction_time);

