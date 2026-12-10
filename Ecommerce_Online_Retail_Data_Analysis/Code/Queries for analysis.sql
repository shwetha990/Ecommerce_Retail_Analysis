select*from data_warehouse.customer_rfm;
select*from data_warehouse.retail_sales;
Step 3. Business SQL questions
Q1. What is the total revenue?
SELECT ROUND(SUM(total_price), 2) AS total_revenue
FROM data_warehouse.retail_sales;
Q2. How many unique customers are there?
SELECT COUNT(DISTINCT customer_id) AS Total_Customers
FROM data_warehouse.retail_sales;
Q3. What are the top 10 countries by revenue?
SELECT
    country,
    ROUND(SUM(total_price), 2) AS Revenue
FROM data_warehouse.retail_sales
GROUP BY country
ORDER BY revenue DESC
LIMIT 10;
Q4. What are the top 10 products by quantity sold?
SELECT
    description,
    SUM(stock_code) AS total_quantity
FROM data_warehouse.retail_sales
GROUP BY dim_product
ORDER BY total_quantity DESC
LIMIT 10;
Q4. What are the top 10 products by quantity sold?
SELECT
    quantity,
    SUM(quantity) AS total_quantity
FROM data_warehouse.retail_sales
GROUP BY quantity
ORDER BY total_quantity DESC
LIMIT 10;
Q5. What is the monthly revenue?
SELECT
    invoice_year,
    invoice_month,
    ROUND(SUM(total_price), 2) AS monthly_revenue
FROM data_warehouse.retail_sales
GROUP BY invoice_year,invoice_month
ORDER BY invoice_year,invoice_month;
Q4. Who are the top 10 customers by spending?
SELECT
    customer_id,
    ROUND(SUM(total_price), 2) AS total_spending
FROM data_warehouse.retail_sales
GROUP BY customer_id
ORDER BY total_spending DESC
LIMIT 10;
Q5. Which customers placed more than 5 orders?
SELECT
    customer_id,
    COUNT(DISTINCT invoice_no) AS total_orders
FROM data_warehouse.retail_sales
GROUP BY customer_id
HAVING COUNT(DISTINCT invoice_no) > 5
ORDER BY total_orders DESC;
Q6. What is the average order value?
SELECT
    ROUND(
        SUM(total_price) /
        COUNT(DISTINCT invoice_no), 2
    ) AS Average_Order_Value
FROM data_warehouse.retail_sales;
Q9. What are the top 3 products in each country by revenue?
WITH retail_sales AS (
    SELECT
        country,
        description,
        SUM(total_price) AS revenue,

        DENSE_RANK() OVER (
            PARTITION BY country
            ORDER BY SUM(total_price) DESC
        ) AS productrank

    FROM data_warehouse.retail_sales
    GROUP BY country,description
)

SELECT *
FROM data_warehouse.dim_product
WHERE productrank <= 3
ORDER BY country,productrank;
Q10. What is the country-wise customer count?

SELECT
    Country,
    COUNT(DISTINCT CustomerID) AS Total_Customers
FROM retail_sales
GROUP BY Country
ORDER BY Total_Customers DESC;