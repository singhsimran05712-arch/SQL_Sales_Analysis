SELECT COUNT(*) AS Total_Records
FROM orders;
USE sales_analysis;

LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Orders.csv'
INTO TABLE orders
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;
SELECT COUNT(*) AS Total_Records
FROM orders;
SELECT * FROM orders
LIMIT 10;
SELECT SUM(Sales) AS Total_Revenue
FROM orders;
SELECT
 `Product Name`,
    SUM(Sales) AS Total_Sales
FROM orders
GROUP BY `Product Name`
ORDER BY Total_Sales DESC
LIMIT 10;
SELECT
    Category,
    SUM(Sales) AS Total_Sales
FROM orders
GROUP BY Category
ORDER BY Total_Sales DESC;
SELECT
    DATE_FORMAT(STR_TO_DATE(`Order Date`, '%m/%d/%Y'), '%Y-%m') AS Month,
    SUM(Sales) AS Monthly_Sales
FROM orders
GROUP BY Month
ORDER BY Month;
SELECT
    Region,
    SUM(Sales) AS Total_Sales
FROM orders
GROUP BY Region
ORDER BY Total_Sales DESC;
SELECT
    `Product Name`,
    SUM(Profit) AS Total_Profit
FROM orders
GROUP BY `Product Name`
ORDER BY Total_Profit DESC
LIMIT 10;
USE sales_analysis;
SELECT
    `Customer Name`,
    SUM(Sales) AS Total_Sales
FROM orders
GROUP BY `Customer Name`
ORDER BY Total_Sales DESC
LIMIT 10;
SELECT
    Segment,
    SUM(Sales) AS Total_Sales
FROM orders
GROUP BY Segment
ORDER BY Total_Sales DESC;



SELECT
    Category,
    `Sub-Category`,
    SUM(Quantity) AS Total_Quantity,
    SUM(Sales) AS Total_Sales
FROM orders
GROUP BY Category, `Sub-Category`
ORDER BY Total_Quantity DESC
LIMIT 10;
USE sales_analysis;

SELECT
    SUM(Sales) / COUNT(DISTINCT `Order ID`) AS Average_Order_Value
FROM orders;