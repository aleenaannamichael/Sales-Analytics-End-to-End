CREATE DATABASE sales;

USE sales;

CREATE TABLE sales_data (
    Order_ID INT,
    Order_Date DATE,
    Month VARCHAR(20),
    Customer_Name VARCHAR(100),
    Region VARCHAR(50),
    Product VARCHAR(100),
    Category VARCHAR(50),
    Quantity INT,
    Price int,
    Sales int
);
SELECT COUNT(*) AS Total_Records
FROM sales_data;

select * from sales_data;

SELECT Order_ID, Customer_Name, Product, Sales
FROM sales_data;

SELECT *
FROM sales_data
WHERE Region='East';

SELECT *
FROM sales_data
WHERE Sales > 30000;

SELECT *
FROM sales_data
ORDER BY Sales DESC;

SELECT *
FROM sales_data
ORDER BY Sales ASC;

SELECT
    Region,
    SUM(Sales) AS Total_Sales
FROM sales_data
GROUP BY Region;

SELECT
    Product,
    SUM(Sales) AS Total_Sales
FROM sales_data
GROUP BY Product;

SELECT
    Month,
    SUM(Sales) AS Total_Sales
FROM sales_data
GROUP BY Month;

SELECT
    Region,
    SUM(Sales) AS Total_Sales
FROM sales_data
GROUP BY Region
HAVING SUM(Sales) > 100000;

SELECT
    Product,
    SUM(Sales) AS Revenue
FROM sales_data
GROUP BY Product
ORDER BY Revenue DESC
LIMIT 5;

SELECT
    Customer_Name,
    COUNT(Order_ID) AS Orders,
    SUM(Quantity) AS Quantity_Purchased,
    SUM(Sales) AS Total_Spent
FROM sales_data
GROUP BY Customer_Name
ORDER BY Total_Spent DESC;

CREATE TABLE customers (
    Customer_Name VARCHAR(100),
    City VARCHAR(50)
);

INSERT INTO customers VALUES
('Customer_24','Kochi'),
('Customer_27','Thrissur'),
('Customer_35','Calicut');

SELECT
    s.Customer_Name,
    s.Product,
    s.Sales,
    c.City
FROM sales_data s
INNER JOIN customers c
ON s.Customer_Name = c.Customer_Name;

SELECT
    s.Customer_Name,
    c.City
FROM sales_data s
LEFT JOIN customers c
ON s.Customer_Name = c.Customer_Name;

SELECT
    s.Customer_Name,
    c.City
FROM sales_data s
RIGHT JOIN customers c
ON s.Customer_Name = c.Customer_Name;

SELECT *
FROM sales_data
WHERE Sales >
(
    SELECT AVG(Sales)
    FROM sales_data
);

