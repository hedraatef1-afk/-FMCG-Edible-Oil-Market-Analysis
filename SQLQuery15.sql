-- 1. Total Records and Date Range
SELECT COUNT(*) AS total_records FROM [KxP_store].[dbo].[oil_sales_assignment_dataset-selected-columns2];

-- 2. Geographic Distribution & Market Share by City
SELECT 
    city,
    COUNT(DISTINCT store_name) AS total_stores,
    COUNT(*) AS total_transactions,
    CAST(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER() AS DECIMAL(5,2)) AS market_share_pct
FROM [KxP_store].[dbo].[oil_sales_assignment_dataset-selected-columns2]
GROUP BY city
ORDER BY total_transactions DESC;

-- 3. Top Product Classes Sold
SELECT 
    class,
    COUNT(*) AS total_sales_count,
    CAST(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER() AS DECIMAL(5,2)) AS share_percentage
FROM [KxP_store].[dbo].[oil_sales_assignment_dataset-selected-columns2]
GROUP BY class
ORDER BY total_sales_count DESC;

-- 4. Top Manufacturers Performance
SELECT 
    manufacturer,
    COUNT(DISTINCT brand) AS total_brands,
    COUNT(*) AS total_sales,
    CAST(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER() AS DECIMAL(5,2)) AS market_share_pct
FROM [KxP_store].[dbo].[oil_sales_assignment_dataset-selected-columns2]
GROUP BY manufacturer
ORDER BY total_sales DESC;

-- 5. Yearly Product Ranking using Window Functions
SELECT 
    year,
    class,
    COUNT(*) AS total_sales,
    RANK() OVER (PARTITION BY year ORDER BY COUNT(*) DESC) AS rank_in_year
FROM [KxP_store].[dbo].[oil_sales_assignment_dataset-selected-columns2]
GROUP BY year, class
ORDER BY year ASC, rank_in_year ASC;