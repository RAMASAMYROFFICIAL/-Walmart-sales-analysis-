CREATE DATABASE walmarts;
USE walmarts;
SELECT * FROM sales;
DESC sales;
ALTER TABLE  sales CHANGE `Customer type` customer_type VARCHAR(100);
ALTER TABLE sales CHANGE `Invoice ID` invoice_id VARCHAR(100);
ALTER TABLE sales CHANGE `Product line` Product_line VARCHAR(100);
ALTER TABLE sales CHANGE`Unit Price` Unit_price DECIMAL(10,2);
ALTER TABLE sales CHANGE `Tax 5%`  tax_5 DECIMAL(10,2);
ALTER TABLE sales CHANGE `gross margin percentage` gross_margin_percentage DECIMAL(10,2);
ALTER TABLE sales CHANGE `gross income` gross_income DECIMAL(10,2);
-------------------------------------------------------------------------------------------------------------------------------
# (28.05.2025)
/*Add a new column named `time_of_day` to give insight of sales in
the Morning,
Afternoon and Evening. This will help answer the question on which part
of the day most sales are made.*/

ALTER TABLE sales  ADD COLUMN time_of_day VARCHAR(100);
SELECT * FROM sales;

SELECT TIME,
CASE
    WHEN time BETWEEN '00:00:00' AND'12:00:00' THEN 'MORNING'
    WHEN time BETWEEN '12:01:00' AND '16:00:00' THEN 'AFTERNOON'
    ELSE 'EVENING'
    END AS time
    FROM sales;
    
    UPDATE sales
    SET time_of_day = (CASE
    WHEN time BETWEEN '00:00:00' AND'12:00:00' THEN 'MORNING'
    WHEN time BETWEEN '12:01:00' AND '16:00:00' THEN 'AFTERNOON'
    ELSE 'EVENING'
    END);
    
    ALTER TABLE sales
    MODIFY COLUMN time_of_day VARCHAR(100) AFTER TIME;
    
    /*Add a new column named `day_name` that contains the extracted
days of the week on which the given transaction took place (Mon,
Tue, Wed, Thur, Fri). This will help answer the question on which
week of the day each branch is busiest.*/

ALTER TABLE sales ADD COLUMN day_name VARCHAR(100);

SELECT date, dayname(date)
FROM sales;
UPDATE sales
SET day_name = dayname(date);

ALTER TABLE sales
MODIFY COLUMN day_name VARCHAR(100) AFTER date;
SELECT * FROM sales;

/*Add a new column named `month_name` that contains the extracted months
of the year on which the given transaction took place (Jan, Feb, Mar). Help
determine which month of the year has the most sales and profit.*/

ALTER TABLE sales ADD COLUMN month_name VARCHAR(100);

SELECT date, MONTHNAME(DATE)
FROM sales;
UPDATE sales 
SET month_name = MONTHNAME(DATE);

ALTER TABLE sales
MODIFY COLUMN month_name VARCHAR (100) AFTER day_name;

--

-- How many unique cities does the data have?
SELECT DISTINCT city
FROM sales;

-- In which city is each branch?

SELECT DISTINCT city,branch
FROM sales;
SELECT * FROM sales;


-- Product Analysis:

-- 1. How many unique product lines does the data have?
SELECT COUNT(DISTINCT  product_line) AS 'UNIQUE PRODUCT LINE'
FROM sales;
-- 2. What is the most common payment method?
SELECT DISTINCT  payment
FROM sales;

SELECT MAX(payment)
FROM sales;

-- 3. What is the most selling product line?
SELECT 
       product_line,
      SUM(quantity) AS'QUQNTITY'
      FROM sales
      GROUP BY product_line 
      ORDER BY sum(quantity) DESC;
      
      
      
-- 4. What is the total revenue by month?
SELECT month_name,
         SUM(quantity * unit_price) AS 'TOTAL SALES'
         FROM sales
         GROUP BY month_name
         ORDER BY SUM(quantity * unit_price) DESC;
         
-- 5. What month had the largest COGS?
  SELECT month_name,
  ROUND(SUM(cogs),2) AS 'Mximun COGS'
  FROM sales
  GROUP BY month_name
  ORDER BY SUM(cogs) DESC
  LIMIT 1;
  -- 6. What product line had the largest revenue?
  SELECT product_line ,
	 SUM(quantity * unit_price)  AS 'TOTAL'
     FROM sales
     GROUP BY product_line
     ORDER BY SUM(quantity * unit_price) DESC;
     SELECT * FROM sales;
     
-- 5. What is the city with the largest revenue?
SELECT Branch, City,
       SUM(quantity * unit_price) AS 'CITY REVENUE'
       FROM sales
       GROUP BY Branch,city
       ORDER BY  SUM(quantity * unit_price) DESC;
       
-- 6. What product line had the largest VAT?
SELECT product_line,
       ROUND(AVG (tax_5),2) AS'Largest VAT'
       FROM sales
       GROUP BY product_line
       ORDER BY AVG (tax_5) DESC;
       
/* 7. Fetch each product line and add a column to those product line showing
"Good", "Bad". Good if its greater than average sales*/
SELECT AVG(quantity)
FROM SALES;
SELECT product_line,
 CASE
     WHEN AVG(quantity) > 5.5100 THEN 'GOOD'
     ELSE 'BAD'
     END AS 'GOOD/BAD'
     FROM SALES
     GROUP BY product_line;
/*8. Which branch sold more products than average product sold? we have to use HAVING FUNCTION*/
SELECT  Branch,
         SUM(quantity) AS 'TOTAL SALES'
         FROM sales
         GROUP BY Branch
         HAVING SUM(quantity) > (SELECT AVG(quantity) FROM sales);
    
-- What is the most common product line by gender? 
SELECT Gender,product_line,
   COUNT(gender) AS 'TOTAL COUNT'
   FROM sales
   GROUP BY gender,product_line
   ORDER BY   COUNT(gender) DESC
   LIMIT 1;
   
	
-- 12. What is the average rating of each product line? 
 SELECT product_line,
        ROUND(AVG(Rating),2) AS ' AVERAGE RATING'
        FROM sales
        GROUP BY product_line
        ORDER BY AVG(Rating) DESC;
---------------------------------------------------------------------------------------------------------------------------
	-- (29.05.2025)
	
        
        
      --  Customer Analysis
      SELECT * FROM sales;
      
	-- 1. How many unique customer types does the data have?
    SELECT DISTINCT  customer_type
    FROM sales;
    -- 2. How many unique payment methods does the data have? 
    SELECT   DISTINCT payment
    FROM sales;
    
    -- 3. Which customer type buys the most?
    SELECT customer_type,product_line,
        COUNT(customer_type) AS 'MOST OF BUYS'
        FROM sales
        GROUP BY customer_type,product_line
        ORDER BY  COUNT(customer_type) DESC;
        
        
        
	-- 4. What is the gender of most of the customers? 
    SELECT Gender,
       COUNT(customer_type) AS 'MOST OF COUSTOMER'
       FROM sales
       GROUP BY Gender
       ORDER BY   COUNT(customer_type) DESC;
       
        
        SELECT * FROM sales;
       
-- 5. What is the gender distribution per branch?
  SELECT Branch,
       ROUND(
    COUNT( CASE
         WHEN gender LIKE 'M%' THEN 1 END) *100 / COUNT(*),2) AS 'MALE PERCENTAGE',
         ROUND(
         COUNT(CASE
               WHEN gender LIKE 'F%' THEN 1 END) *100/ COUNT(*),2) AS 'FEMALE PERCENTAGE' 
               FROM sales
               GROUP BY Branch;
       --  6. Which time of the day do customers give most ratings? 
       SELECT  time_of_day,
              ROUND(AVG(Rating),2) AS 'MOST RATING'
              FROM sales
              GROUP BY time_of_day
              ORDER BY  MAX(Rating) DESC;
              
	-- 7. Which time of the day do customers give most ratings per branch? 
        SELECT time_of_day,Branch,
           ROUND(AVG(Rating),2) AS 'MOST RATING BY BRANCH'
           FROM sales
           GROUP BY time_of_day,Branch
           ORDER BY AVG(Rating) DESC; 
           
-- 8. Which day for the week has the best avg ratings? 
  SELECT day_name,
			ROUND(AVG(Rating),2)AS 'BEST AVG RATING'
            FROM sales
            GROUP BY day_name
            HAVING ROUND(AVG(Rating),2) > 7.0
            ORDER BY AVG(Rating) DESC;
            
-- 9. Which day of the week has the best average ratings per branch?
    
         SELECT day_name,Branch,
			ROUND(AVG(Rating),2)AS 'BEST AVG RATING'
            FROM sales
            GROUP BY day_name,Branch
            HAVING ROUND(AVG(Rating),2) > 7.0
            ORDER BY Branch;
            SELECT * FROM sales;
            
           --  Sales Analysis
           
	-- 1. Number of sales made in each time of the day per weekday 
       SELECT time_of_day,day_name,
       COUNT(quantity) AS ' SALES MADE A DAY'
       FROM sales
       WHERE day_name = 'Monday'
       GROUP BY time_of_day,day_name
       ORDER BY    COUNT(quantity) DESC;
       
-- 2. Which of the customer types brings the most revenue?
    SELECT customer_type,
        SUM(quantity * unit_price) AS 'TOTAL SALES'
        FROM sales
        GROUP BY  customer_type
        ORDER BY   SUM(quantity * unit_price) DESC;
        
-- 3. Which city has the largest tax percent/ VAT (**Value Added Tax**)?
    SELECT city,
         ROUND(AVG(tax_5),2) AS 'Tax Percentage'
         FROM sales
         GROUP BY city
         ORDER BY AVG(tax_5) DESC;
         
-- 4. Which customer type pays the most in VAT?
   SELECT customer_type,
        ROUND(AVG(tax_5),2) AS'MOST TAX PERCENTAGE'
        FROM sales
        GROUP BY customer_type
        ORDER BY AVG(tax_5) DESC;
       
             
              
       
        
         
     
    
        
    
    
    
    
    
        
         
      

      


     

      








 
