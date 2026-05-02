-- SQL PROJECT REATAIL SALES ANALYSIS
CREATE DATABASE SQL_PROJECT_P1;
USE SQL_PROJECT_P1;

-- Create TABLE
DROP TABLE IF EXISTS retail_sales;
CREATE TABLE retail_sales
            (
                transaction_id INT PRIMARY KEY,	
                sale_date DATE,	 
                sale_time TIME,	
                customer_id	INT,
                gender	VARCHAR(15),
                age	INT,
                category VARCHAR(15),	
                quantity	INT,
                price_per_unit FLOAT,	
                cogs	FLOAT,
                total_sale FLOAT
            );
            
-- RETRIEVE ALL THE DATA 
SELECT * FROM RETAIL_SALES;

-- CHECKING THE NULL RECORDS
SELECT * FROM RETAIL_SALES
WHERE TRANSACTION_ID IS NULL;

SELECT * FROM RETAIL_SALES
WHERE SALE_DATE IS NULL;

SELECT * FROM RETAIL_SALES
WHERE 
     TRANSACTION_ID IS NULL
     OR 
     SALE_DATE IS NULL
     OR
     SALE_TIME IS NULL
     OR 
     GENDER  IS NULL
     OR
     CATEGORY IS NULL
     OR
     QUANTITY IS NULL
     OR
     COGS IS NULL
     OR
     TOTAL_SALE IS NULL;
     

-- DATA CLEANING (HANDLING THE NULL VALUES)
DELETE FROM RETAIL_SALES
WHERE
     TRANSACTION_ID IS NULL
     OR 
     SALE_DATE IS NULL
     OR
     SALE_TIME IS NULL
     OR 
     GENDER  IS NULL
     OR
     CATEGORY IS NULL
     OR
     QUANTITY IS NULL
     OR
     COGS IS NULL
     OR
     TOTAL_SALE IS NULL;
     

-- DATA EXPLORATION 

-- HOW MANY SALES WE HAVE ?
SELECT COUNT(*) AS TOTAL_SALE FROM RETAIL_SALES;

-- HOW MANY CUSTOMERS WE HAVE ?
SELECT COUNT(DISTINCT CUSTOMER_ID) AS UNIQUE_CUSTOMERS FROM RETAIL_SALES;

-- HOW MANY DISTINCT CATEGORY?
SELECT DISTINCT CATEGORY AS UNIQUE_CATEGORY FROM RETAIL_SALES;



-- DATA ANALYSIS (BUSSINESS KEY PROBLEMS AND ANSWER)

-- My Analysis & Findings
-- Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05
-- Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 10 in the month of Nov-2022
-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.
-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales 
-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.
-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)



-- Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05'

SELECT * 
FROM RETAIL_SALES
WHERE SALE_DATE = '2022-11-05';


-- Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than or equal to 4 in the month of Nov-2022

SELECT *
FROM RETAIL_SALES
WHERE CATEGORY = 'Clothing' AND SALE_DATE BETWEEN '2022-11-01' AND '2022-11-30'
AND QUANTITY >= 4;


-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.

SELECT DISTINCT CATEGORY,SUM(TOTAL_SALE) AS TOTAL_SALES,
COUNT(*) AS TOTAL_ORDER
FROM RETAIL_SALES
GROUP BY CATEGORY;


-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.

SELECT ROUND(AVG(AGE),2) AS AVERAGE_AGE
FROM RETAIL_SALES
WHERE CATEGORY = 'Beauty';

-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.

SELECT *
FROM RETAIL_SALES
WHERE TOTAL_SALE > 1000;

-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.

SELECT CATEGORY,GENDER,COUNT(*) AS TOTAL_TRANSACTION
FROM RETAIL_SALES
GROUP BY CATEGORY,GENDER
ORDER BY CATEGORY;

-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year

SELECT * FROM
(
   SELECT YEAR(SALE_DATE) AS "YEAR",MONTH(SALE_DATE) AS "MONTH",ROUND(AVG(TOTAL_SALE),2) AS AVG_SALE,
   RANK() OVER(PARTITION BY YEAR(SALE_DATE) ORDER BY AVG(TOTAL_SALE) DESC) AS Ranks
   FROM RETAIL_SALES
   GROUP BY YEAR,MONTH
)
 AS T1
WHERE Ranks=1;
     

-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales 

SELECT CUSTOMER_ID,SUM(TOTAL_SALE) AS TOTAL_SALES
FROM RETAIL_SALES
GROUP BY CUSTOMER_ID
ORDER BY TOTAL_SALES DESC
LIMIT 5;



-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.

SELECT CATEGORY,COUNT(DISTINCT CUSTOMER_ID) AS UNIQUE_CUSTOMER
FROM RETAIL_SALES
GROUP BY CATEGORY;

-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)

WITH HOURLY_SALES
AS
(
  SELECT *,
	  CASE 
		  WHEN HOUR(SALE_TIME) < 12 THEN 'MORNING'
		  WHEN HOUR(SALE_TIME) BETWEEN 12 AND 17 THEN 'AFTERNOON'
		  ELSE 'EVENING'
	  END AS SHIFT
 FROM RETAIL_SALES
)
SELECT SHIFT,COUNT(*) AS TOTAL_OREDRS
FROM HOURLY_SALES
GROUP BY SHIFT;