CREATE TABLE sale_store (
transaction_id VARCHAR(15),
customer_id VARCHAR(15),
customer_name VARCHAR(30),
customer_age INT,
gender VARCHAR(15),
product_id VARCHAR(15),
product_name VARCHAR(15),
product_category VARCHAR (15),
quantiy INT,
prce FLOAT,
payment_mode VARCHAR (15),
purchase_date DATE,
time_of_purchase TIME,
status VARCHAR(15)

)

SELECT * FROM sale_store;

SET DATEFORMAT dmy
BULK INSERT sale_store 
FROM 'C:\Users\Meenakshi\Downloads\archive (9)\sales_store_updated_allign_with_video.csv'
WITH ( 
 FIRSTROW = 2,
 FIELDTERMINATOR = ',',
 ROWTERMINATOR = '\n'
 );

 SELECT * FROM sale_store;

 DROP TABLE sales;

 -- making duplicate copy of dataset 'sales'

  SELECT * INTO sales FROM sale_store;

  SELECT * FROM sales;
  SELECT * FROM sale_store;


  -- DATA CLEANING 

  -- STEP : 1 CHECK FOR DUPLICATES


   SELECT transaction_id, COUNT(*)
   FROM sales
   GROUP BY transaction_id
   HAVING COUNT(transaction_id) >1;
 
'''
TXN240646
TXN342128
TXN855235
TXN981773
'''

WITH CTE AS (
SELECT *, 
ROW_NUMBER() OVER(PARTITION BY transaction_id ORDER BY transaction_id) AS row_num
FROM sales
)
SELECT * FROM CTE
WHERE row_num > 1



WITH CTE AS (
SELECT *, 
ROW_NUMBER() OVER(PARTITION BY transaction_id ORDER BY transaction_id) AS row_num
FROM sales
)

SELECT * FROM CTE
WHERE transaction_id IN ('TXN240646','TXN342128','TXN855235','TXN981773')

 -- Deleting duplicates 

WITH CTE AS (
SELECT *, 
ROW_NUMBER() OVER(PARTITION BY transaction_id ORDER BY transaction_id) AS row_num
FROM sales
)

DELETE FROM CTE
WHERE row_num =2;


-- STEP: 2 CORRECTION OF HEADERS

EXEC sp_rename'sales.quantiy','quantity','COLUMN'

EXEC sp_rename'sales.prce','price','COLUMN'

SELECT * FROM sales;


-- STEP: 3 TO CHECK DATATYPE

SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'sales';


-- STEP : 4 TO CHECK NULL VALUES

-- to check null count 

DECLARE @SQL NVARCHAR(MAX) = '';

SELECT @SQL = STRING_AGG(
    'SELECT ''' + COLUMN_NAME + ''' AS ColumnName, 
    COUNT(*) AS NullCount 
    FROM ' + QUOTENAME(TABLE_SCHEMA) + '.sales 
    WHERE ' + QUOTENAME(COLUMN_NAME) + ' IS NULL', 
    ' UNION ALL '
)
WITHIN GROUP (ORDER BY COLUMN_NAME)
FROM INFORMATION_SCHEMA.COLUMNS 
WHERE TABLE_NAME = 'sales';

EXEC sp_executesql @SQL;


-- Treating null values

SELECT *
FROM sales
WHERE transaction_id IS NULL
OR
customer_id IS NULL
OR
customer_name IS NULL
OR 
customer_age IS NULL
OR 
gender IS NULL 
OR 
product_id IS NULL
OR
product_name IS NULL
OR
product_category IS NULL
OR
quantity IS NULL
OR 
price IS NULL
OR
payment_mode IS NULL
OR 
purchase_date IS NULL
OR
time_of_purchase IS NULL
OR
status IS NULL 

-- deleting the outlier 


DELETE FROM sales
WHERE transaction_id IS NULL;

SELECT * FROM sales
WHERE customer_name = 'Ehsaan Ram';


UPDATE sales
SET customer_id = 'CUST9494'
WHERE transaction_id = 'TXN977900';



SELECT * FROM sales
WHERE customer_name = 'Damini Raju';

UPDATE sales
SET customer_id = 'CUST1401'
WHERE transaction_id = 'TXN985663';

SELECT * FROM sales
WHERE customer_id = 'CUST1003';

UPDATE sales
SET customer_name = 'Mahika Saini', customer_age = 35, gender = 'Male'
WHERE transaction_id = 'TXN432798';



SELECT * FROM sales;


-- Data Cleaning 

SELECT DISTINCT(gender) FROM sales;



UPDATE sales
SET gender = 'M'
WHERE gender = 'Male';


UPDATE sales
SET gender = 'F'
WHERE gender = 'Female';


SELECT DISTINCT payment_mode
FROM sales;

UPDATE sales
SET payment_mode = 'Credit Card'
WHERE payment_mode = 'CC';


-- SOLVING BUSINESS RELATED QUESTIONS -- 

-- (1) What are the top 5 most selling products by quantity 

SELECT * FROM sales;

SELECT TOP 5 product_name, SUM(quantity) as total_quantity
FROM sales
WHERE status = 'delivered'
GROUP BY product_name
ORDER BY total_quantity DESC;

 -- from this analysis we get to know that the most selling products or the 
 -- the products which are in demand 



 -- (2) Which products are most frequently cancelled

 SELECT TOP 10 product_name ,COUNT(status) as status_count
 FROM sales 
 WHERE status = 'cancelled'
 GROUP BY product_name
 ORDER BY status_count DESC;

 -- from this query we can identify the poor performing products to 
 -- improve quality or remove from catalog


 --(3) What time of the day has the highest number of purchases 


  SELECT * FROM sales;

  SELECT 
  CASE
  WHEN DATEPART(HOUR, time_of_purchase) BETWEEN 0 AND 5 THEN 'Night'
  WHEN DATEPART(HOUR, time_of_purchase) BETWEEN 6 AND 11 THEN 'Morning'
  WHEN DATEPART(HOUR, time_of_purchase) BETWEEN 12 AND 17 THEN 'Afternoon'
  WHEN DATEPART(HOUR, time_of_purchase) BETWEEN 18 AND 23 THEN 'Evening'

END AS time_of_day,
COUNT(*) AS  total_order 
FROM sales 
GROUP BY 
  CASE
  WHEN DATEPART(HOUR, time_of_purchase) BETWEEN 0 AND 5 THEN 'Night'
  WHEN DATEPART(HOUR, time_of_purchase) BETWEEN 6 AND 11 THEN 'Morning'
  WHEN DATEPART(HOUR, time_of_purchase) BETWEEN 12 AND 17 THEN 'Afternoon'
  WHEN DATEPART(HOUR, time_of_purchase) BETWEEN 18 AND 23 THEN 'Evening'
  END;


-- With the help of this analysis we can optimize staffing, promotions and derver loads 


-- (4) Who are the top 5 highest spending customer 

SELECT * FROM sales;

SELECT TOP 5 customer_name,
FORMAT(SUM(price*quantity),'C0', 'en-IN') AS total_spend
FROM sales 
GROUP BY customer_name
ORDER BY SUM(price*quantity) DESC

-- with the help of this analysis we can reward our VIP customers via personalised 
-- offers , loyalty rewards and retention 


--(5) Which product category generate the highest revenue 

SELECT * FROM sales;

SELECT product_category, FORMAT(SUM(price*quantity), 'C0', 'en-IN' ) AS revenue
FROM sales
GROUP BY product_category
ORDER BY SUM(price*quantity) DESC 

-- We can refine product strategy, supply chain and promotions allowing the business 
-- to invest more in high-margin or high-demand categories 


--(6) What is the rate or percentage of return/cancellation per category 

SELECT product_category, 
FORMAT(COUNT(CASE WHEN status = 'cancelled' THEN 1 END)*100.0/COUNT(*), 'N3')+ ' %' AS cancelled_percentage 
FROM sales 
GROUP BY product_category 
ORDER BY cancelled_percentage;


SELECT product_category,
FORMAT(COUNT(CASE WHEN status = 'returned' THEN 1 END)*100.0/COUNT(*),'N3')+ ' %' AS return_percentage
FROM sales
GROUP BY product_category 
ORDER BY return_percentage DESC;



-- This help reduce returns, improve product description/expectations. Helps identufy and fix product
-- or logistics issues



-- (7) What is the most preferred payment mode 

SELECT * FROM sales;

SELECT payment_mode, COUNT(payment_mode) AS payment_count
FROM sales
GROUP BY payment_mode
ORDER BY payment_count DESC 

-- streamline payment processing, priortize popular mode 

-- (8) How does age group affect purchasing behaviour


SELECT * FROM sales;


SELECT 
CASE WHEN customer_age BETWEEN 18 AND 25 THEN '18-25'
     WHEN customer_age BETWEEN 26 AND 35 THEN '26-35'
     WHEN customer_age BETWEEN 36 AND 50 THEN '36-50'
     ELSE '51+'
  END AS customer_age,
  SUM(price*quantity) AS total_purchase 
  FROM sales
  GROUP BY CASE WHEN customer_age BETWEEN 18 AND 25 THEN '18-25'
     WHEN customer_age BETWEEN 26 AND 35 THEN '26-35'
     WHEN customer_age BETWEEN 36 AND 50 THEN '36-50'
     ELSE '51+'
  END
  ORDER BY total_purchase DESC


-- Target marketing and product recommendations by age group 


-- (9) What is the monthly sales trend 

SELECT FORMAT(purchase_date, 'yyyy-MM') AS Month_year,
SUM(price*quantity) AS total_sales,
SUM(quantity) AS total_quantity 
FROM sales
GROUP BY FORMAT(purchase_date, 'yyyy-MM')

-- Plan inventory and marketing according to seasonal trends 


-- (10) Are certain gender buying more specific product category 

SELECT * FROM sales;

SELECT gender, product_category ,COUNT(product_category) AS total_purchase 
FROM sales
GROUP BY gender, product_category
ORDER BY gender;


-- or

SELECT *
FROM (
SELECT gender,product_category
FROM sales
)AS source_table
PIVOT (
COUNT(gender) 
FOR gender IN ([M], [F])
)AS pivot_table
ORDER BY product_category

-- Gender-focused campaigns, personalized ads


