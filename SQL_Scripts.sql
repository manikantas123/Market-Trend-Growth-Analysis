/* =========================================
   Market Trend & Growth Analysis
   Author: Manikanta Mummidi
   Database: MarketGrowth_Analysis
   ========================================= */

-- Create Database
CREATE DATABASE MarketGrowth_Analysis;
GO

USE MarketGrowth_Analysis;
GO

-- ===============================
-- Create Sales Data Table
-- ===============================
CREATE TABLE Sales_Data (
    order_id INT IDENTITY(1,1) PRIMARY KEY,
    order_date DATE,
    product_category VARCHAR(50),
    region VARCHAR(50),
    revenue DECIMAL(12,2)
);

-- ===============================
-- Create Market Share Table
-- ===============================
CREATE TABLE Market_Share (
    year INT,
    company VARCHAR(50),
    market_share DECIMAL(5,2)
);

-- ===============================
-- Insert Sales Data (Multi-Year)
-- ===============================
INSERT INTO Sales_Data (order_date, product_category, region, revenue) VALUES
('2021-02-15','Electronics','South',52000),
('2021-06-10','Furniture','North',31000),
('2021-10-05','Clothing','East',18000),

('2022-03-12','Electronics','South',78000),
('2022-07-19','Furniture','West',42000),
('2022-11-23','Clothing','North',26000),

('2023-01-18','Electronics','East',95000),
('2023-05-25','Furniture','South',48000),
('2023-09-30','Clothing','West',34000),

('2024-02-14','Electronics','South',125000),
('2024-06-21','Furniture','East',56000),
('2024-10-11','Clothing','North',39000);

-- ===============================
-- Insert Market Share Data
-- ===============================
INSERT INTO Market_Share (year, company, market_share) VALUES
(2021,'Alpha Corp',42),
(2021,'Beta Ltd',33),
(2021,'Gamma Inc',25),

(2022,'Alpha Corp',44),
(2022,'Beta Ltd',32),
(2022,'Gamma Inc',24),

(2023,'Alpha Corp',46),
(2023,'Beta Ltd',31),
(2023,'Gamma Inc',23),

(2024,'Alpha Corp',48),
(2024,'Beta Ltd',30),
(2024,'Gamma Inc',22);

-- ===============================
-- Trend Analysis Queries
-- ===============================

-- Year-wise Revenue Trend
SELECT
    YEAR(order_date) AS year,
    SUM(revenue) AS total_revenue
FROM Sales_Data
GROUP BY YEAR(order_date)
ORDER BY year;

-- Year-over-Year Growth
WITH yearly_revenue AS (
    SELECT
        YEAR(order_date) AS year,
        SUM(revenue) AS total_revenue
    FROM Sales_Data
    GROUP BY YEAR(order_date)
)
SELECT
    year,
    total_revenue,
    LAG(total_revenue) OVER (ORDER BY year) AS previous_year_revenue,
    ROUND(
        (total_revenue - LAG(total_revenue) OVER (ORDER BY year)) * 100.0 /
        LAG(total_revenue) OVER (ORDER BY year), 2
    ) AS yoy_growth_percentage
FROM yearly_revenue;

-- Category-wise Revenue
SELECT
    product_category,
    SUM(revenue) AS total_revenue
FROM Sales_Data
GROUP BY product_category
ORDER BY total_revenue DESC;

-- Region-wise Revenue
SELECT
    region,
    SUM(revenue) AS total_revenue
FROM Sales_Data
GROUP BY region
ORDER BY total_revenue DESC;

-- Market Share Trend
SELECT
    year,
    company,
    market_share,
    market_share -
    LAG(market_share) OVER (PARTITION BY company ORDER BY year) AS share_change
FROM Market_Share
ORDER BY company, year;
