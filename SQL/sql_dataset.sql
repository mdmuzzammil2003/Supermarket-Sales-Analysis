
-- =====================================================
-- PROJECT: SUPERMARKET SALES ANALYSIS
-- DATABASE: MySQL 8.0
-- DATASET: 1000 rows | 17 columns
-- =====================================================


-- 1. CREATE DATABASE
CREATE DATABASE IF NOT EXISTS Supermarket_Analysis;
USE Supermarket_Analysis;


-- 2. CREATE TABLE
-- Import supermarket_sales.csv into this table
-- using MySQL Workbench's Table Data Import Wizard.

CREATE TABLE IF NOT EXISTS supermarket_sales (
    `Invoice ID` VARCHAR(20) PRIMARY KEY,
    `Branch` VARCHAR(5),
    `City` VARCHAR(50),
    `Customer type` VARCHAR(30),
    `Gender` VARCHAR(15),
    `Product line` VARCHAR(100),
    `Unit price` DECIMAL(10,2),
    `Quantity` INT,
    `Tax 5%` DECIMAL(10,4),
    `Total` DECIMAL(12,4),
    `Date` VARCHAR(20),
    `Time` VARCHAR(20),
    `Payment` VARCHAR(30),
    `cogs` DECIMAL(12,4),
    `gross margin percentage` DECIMAL(10,6),
    `gross income` DECIMAL(12,4),
    `Rating` DECIMAL(4,2)
);


-- =====================================================
-- SECTION 1: DATA EXPLORATION & DATA QUALITY
-- =====================================================

-- 3. View the dataset
SELECT *
FROM supermarket_sales
LIMIT 10;


-- 4. Total number of records
SELECT COUNT(*) AS Total_Records
FROM supermarket_sales;


-- 5. Check for duplicate invoice IDs
SELECT `Invoice ID`, COUNT(*) AS Duplicate_Count
FROM supermarket_sales
GROUP BY `Invoice ID`
HAVING COUNT(*) > 1;


-- 6. Check for missing values
SELECT
    SUM(`Invoice ID` IS NULL) AS Missing_Invoice_ID,
    SUM(`City` IS NULL) AS Missing_City,
    SUM(`Product line` IS NULL) AS Missing_Product_Line,
    SUM(`Unit price` IS NULL) AS Missing_Unit_Price,
    SUM(`Quantity` IS NULL) AS Missing_Quantity,
    SUM(`Total` IS NULL) AS Missing_Total,
    SUM(`Rating` IS NULL) AS Missing_Rating
FROM supermarket_sales;


-- 7. Check unique cities
SELECT DISTINCT `City`
FROM supermarket_sales;


-- 8. Check unique product lines
SELECT DISTINCT `Product line`
FROM supermarket_sales;


-- 9. Check the date range
SELECT
    MIN(STR_TO_DATE(`Date`, '%m/%d/%Y')) AS First_Sale_Date,
    MAX(STR_TO_DATE(`Date`, '%m/%d/%Y')) AS Last_Sale_Date
FROM supermarket_sales;


-- =====================================================
-- SECTION 2: KEY BUSINESS METRICS
-- =====================================================

-- 10. Overall business performance
SELECT
    ROUND(SUM(`Total`), 2) AS Total_Revenue,
    COUNT(DISTINCT `Invoice ID`) AS Total_Transactions,
    ROUND(AVG(`Total`), 2) AS Average_Transaction_Value,
    SUM(`Quantity`) AS Total_Quantity_Sold,
    ROUND(SUM(`gross income`), 2) AS Total_Gross_Income,
    ROUND(AVG(`Rating`), 2) AS Average_Customer_Rating
FROM supermarket_sales;


-- 11. Revenue by product line
SELECT
    `Product line`,
    ROUND(SUM(`Total`), 2) AS Total_Revenue
FROM supermarket_sales
GROUP BY `Product line`
ORDER BY Total_Revenue DESC;


-- 12. Product line performance
SELECT
    `Product line`,
    COUNT(*) AS Total_Transactions,
    SUM(`Quantity`) AS Total_Quantity,
    ROUND(SUM(`Total`), 2) AS Total_Revenue,
    ROUND(AVG(`Total`), 2) AS Average_Transaction,
    ROUND(AVG(`Rating`), 2) AS Average_Rating
FROM supermarket_sales
GROUP BY `Product line`
ORDER BY Total_Revenue DESC;


-- 13. Revenue by city
SELECT
    `City`,
    ROUND(SUM(`Total`), 2) AS Total_Revenue,
    COUNT(*) AS Total_Transactions,
    ROUND(AVG(`Total`), 2) AS Average_Transaction
FROM supermarket_sales
GROUP BY `City`
ORDER BY Total_Revenue DESC;


-- 14. Revenue by branch
SELECT
    `Branch`,
    `City`,
    ROUND(SUM(`Total`), 2) AS Total_Revenue,
    SUM(`Quantity`) AS Total_Quantity
FROM supermarket_sales
GROUP BY `Branch`, `City`
ORDER BY Total_Revenue DESC;


-- =====================================================
-- SECTION 3: CUSTOMER & PAYMENT ANALYSIS
-- =====================================================

-- 15. Sales by gender
SELECT
    `Gender`,
    COUNT(*) AS Total_Transactions,
    ROUND(SUM(`Total`), 2) AS Total_Revenue,
    ROUND(AVG(`Total`), 2) AS Average_Transaction
FROM supermarket_sales
GROUP BY `Gender`;


-- 16. Sales by customer type
SELECT
    `Customer type`,
    COUNT(*) AS Total_Transactions,
    ROUND(SUM(`Total`), 2) AS Total_Revenue,
    ROUND(AVG(`Total`), 2) AS Average_Transaction
FROM supermarket_sales
GROUP BY `Customer type`
ORDER BY Total_Revenue DESC;


-- 17. Most popular payment method
SELECT
    `Payment`,
    COUNT(*) AS Transaction_Count,
    ROUND(SUM(`Total`), 2) AS Total_Revenue
FROM supermarket_sales
GROUP BY `Payment`
ORDER BY Transaction_Count DESC;


-- 18. Average customer rating by product line
SELECT
    `Product line`,
    ROUND(AVG(`Rating`), 2) AS Average_Rating
FROM supermarket_sales
GROUP BY `Product line`
ORDER BY Average_Rating DESC;


-- =====================================================
-- SECTION 4: GROUP BY & HAVING ANALYSIS
-- =====================================================

-- 19. Product lines generating revenue above 50,000
SELECT
    `Product line`,
    ROUND(SUM(`Total`), 2) AS Total_Revenue
FROM supermarket_sales
GROUP BY `Product line`
HAVING SUM(`Total`) > 50000
ORDER BY Total_Revenue DESC;


-- 20. Cities with more than 300 transactions
SELECT
    `City`,
    COUNT(*) AS Total_Transactions
FROM supermarket_sales
GROUP BY `City`
HAVING COUNT(*) > 300;


-- 21. Product lines with an average rating above 7
SELECT
    `Product line`,
    ROUND(AVG(`Rating`), 2) AS Average_Rating
FROM supermarket_sales
GROUP BY `Product line`
HAVING AVG(`Rating`) > 7;


-- =====================================================
-- SECTION 5: SUBQUERIES
-- =====================================================

-- 22. Transactions above the overall average transaction value
SELECT
    `Invoice ID`,
    `City`,
    `Product line`,
    `Total`
FROM supermarket_sales
WHERE `Total` > (
    SELECT AVG(`Total`)
    FROM supermarket_sales
)
ORDER BY `Total` DESC;


-- 23. Product lines generating more revenue than
-- the average revenue across all product lines
SELECT
    `Product line`,
    ROUND(SUM(`Total`), 2) AS Total_Revenue
FROM supermarket_sales
GROUP BY `Product line`
HAVING SUM(`Total`) > (
    SELECT AVG(Product_Revenue)
    FROM (
        SELECT SUM(`Total`) AS Product_Revenue
        FROM supermarket_sales
        GROUP BY `Product line`
    ) AS Revenue_Summary
);


-- 24. Find the highest revenue-generating product line
SELECT
    `Product line`,
    ROUND(SUM(`Total`), 2) AS Total_Revenue
FROM supermarket_sales
GROUP BY `Product line`
HAVING SUM(`Total`) = (
    SELECT MAX(Product_Revenue)
    FROM (
        SELECT SUM(`Total`) AS Product_Revenue
        FROM supermarket_sales
        GROUP BY `Product line`
    ) AS Revenue_Summary
);


-- =====================================================
-- SECTION 6: COMMON TABLE EXPRESSIONS (CTEs)
-- =====================================================

-- 25. Rank cities based on total revenue
WITH City_Revenue AS (
    SELECT
        `City`,
        SUM(`Total`) AS Total_Revenue
    FROM supermarket_sales
    GROUP BY `City`
)
SELECT
    `City`,
    ROUND(Total_Revenue, 2) AS Total_Revenue
FROM City_Revenue
ORDER BY Total_Revenue DESC;


-- 26. Calculate revenue contribution by product line
WITH Product_Revenue AS (
    SELECT
        `Product line`,
        SUM(`Total`) AS Total_Revenue
    FROM supermarket_sales
    GROUP BY `Product line`
)
SELECT
    `Product line`,
    ROUND(Total_Revenue, 2) AS Total_Revenue,
    ROUND(
        Total_Revenue * 100 / SUM(Total_Revenue) OVER (),
        2
    ) AS Revenue_Contribution_Percentage
FROM Product_Revenue
ORDER BY Total_Revenue DESC;


-- =====================================================
-- SECTION 7: WINDOW FUNCTIONS
-- =====================================================

-- 27. Rank product lines by revenue
WITH Product_Revenue AS (
    SELECT
        `Product line`,
        SUM(`Total`) AS Total_Revenue
    FROM supermarket_sales
    GROUP BY `Product line`
)
SELECT
    `Product line`,
    ROUND(Total_Revenue, 2) AS Total_Revenue,
    RANK() OVER (ORDER BY Total_Revenue DESC) AS Revenue_Rank
FROM Product_Revenue;


-- 28. Rank product lines within each city
WITH City_Product_Revenue AS (
    SELECT
        `City`,
        `Product line`,
        SUM(`Total`) AS Total_Revenue
    FROM supermarket_sales
    GROUP BY `City`, `Product line`
)
SELECT
    `City`,
    `Product line`,
    ROUND(Total_Revenue, 2) AS Total_Revenue,
    DENSE_RANK() OVER (
        PARTITION BY `City`
        ORDER BY Total_Revenue DESC
    ) AS Product_Rank
FROM City_Product_Revenue
ORDER BY `City`, Product_Rank;


-- 29. Running total of daily revenue
WITH Daily_Revenue AS (
    SELECT
        STR_TO_DATE(`Date`, '%m/%d/%Y') AS Sale_Date,
        SUM(`Total`) AS Daily_Revenue
    FROM supermarket_sales
    GROUP BY STR_TO_DATE(`Date`, '%m/%d/%Y')
)
SELECT
    Sale_Date,
    ROUND(Daily_Revenue, 2) AS Daily_Revenue,
    ROUND(
        SUM(Daily_Revenue) OVER (
            ORDER BY Sale_Date
        ),
        2
    ) AS Running_Revenue
FROM Daily_Revenue
ORDER BY Sale_Date;


-- 30. Monthly revenue trend
WITH Monthly_Revenue AS (
    SELECT
        DATE_FORMAT(
            STR_TO_DATE(`Date`, '%m/%d/%Y'),
            '%Y-%m'
        ) AS Sales_Month,
        SUM(`Total`) AS Total_Revenue
    FROM supermarket_sales
    GROUP BY DATE_FORMAT(
        STR_TO_DATE(`Date`, '%m/%d/%Y'),
        '%Y-%m'
    )
)
SELECT
    Sales_Month,
    ROUND(Total_Revenue, 2) AS Total_Revenue,
    ROUND(
        LAG(Total_Revenue) OVER (ORDER BY Sales_Month),
        2
    ) AS Previous_Month_Revenue,
    ROUND(
        Total_Revenue - LAG(Total_Revenue) OVER (
            ORDER BY Sales_Month
        ),
        2
    ) AS Revenue_Change
FROM Monthly_Revenue
ORDER BY Sales_Month;


-- =====================================================
-- END OF PROJECT
-- =====================================================
