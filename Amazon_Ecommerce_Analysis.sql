USE project;
GO

-- =====================================================
-- 01. DATA OVERVIEW
-- =====================================================

-- Preview the dataset
SELECT TOP 10 *
FROM dbo.Amazon_Data;

-- Check total and unique rows
SELECT
    COUNT(*) AS Total_Rows,
    (SELECT COUNT(*)
     FROM (SELECT DISTINCT * FROM dbo.Amazon_Data) AS D
    ) AS Unique_Rows
FROM dbo.Amazon_Data;

-- Get table structure and column information
EXEC sp_help 'dbo.Amazon_Data';

-- Check missing values in all columns
SELECT
    COUNT(*) AS Total_Rows,
    COUNT(user_id) AS user_id_Count,
    COUNT(product_id) AS product_id_Count,
    COUNT(category) AS category_Count,
    COUNT(subcategory) AS subcategory_Count,
    COUNT(brand) AS brand_Count,
    COUNT(price) AS price_Count,
    COUNT(discount) AS discount_Count,
    COUNT(final_price) AS final_price_Count,
    COUNT(rating) AS rating_Count,
    COUNT(review_count) AS review_count_Count,
    COUNT(stock) AS stock_Count,
    COUNT(seller_id) AS seller_id_Count,
    COUNT(seller_rating) AS seller_rating_Count,
    COUNT(purchase_date) AS purchase_date_Count,
    COUNT(shipping_time_days) AS shipping_time_days_Count,
    COUNT(location) AS location_Count,
    COUNT(device) AS device_Count,
    COUNT(payment_method) AS payment_method_Count,
    COUNT(is_returned) AS is_returned_Count,
    COUNT(delivery_status) AS delivery_status_Count
FROM dbo.Amazon_Data;

-- Count unique users, products, and sellers
SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT user_id) AS Unique_Users,
    COUNT(DISTINCT product_id) AS Unique_Products,
    COUNT(DISTINCT seller_id) AS Unique_Sellers
FROM dbo.Amazon_Data;

-- Check the date range
SELECT
    MIN(purchase_date) AS First_Date,
    MAX(purchase_date) AS Last_Date
FROM dbo.Amazon_Data;


-- =====================================================
-- 02. DATA QUALITY CHECKS
-- =====================================================

-- Check price, discount, and final price ranges
SELECT
    MIN(price) AS Min_Price,
    MAX(price) AS Max_Price,
    MIN(discount) AS Min_Discount,
    MAX(discount) AS Max_Discount,
    MIN(final_price) AS Min_Final_Price,
    MAX(final_price) AS Max_Final_Price
FROM dbo.Amazon_Data;

-- Count prices with a difference greater than 0.02
SELECT COUNT(*) AS Incorrect_Prices
FROM dbo.Amazon_Data
WHERE ABS(
    final_price - price * (1 - discount / 100.0)
) > 0.02;

-- Calculate the average percentage difference in prices
SELECT
    AVG(
        ABS(final_price - price * (1 - discount / 100.0))
        / NULLIF(price, 0) * 100
    ) AS Avg_Error_Percentage
FROM dbo.Amazon_Data;

-- Check the minimum, maximum, and average price difference
SELECT
    MIN(Difference) AS Min_Difference,
    MAX(Difference) AS Max_Difference,
    AVG(ABS(Difference)) AS Avg_Absolute_Difference
FROM (
    SELECT
        final_price - (price * (1 - discount / 100.0)) AS Difference
    FROM dbo.Amazon_Data
) AS Price_Check;

-- Check product and seller rating ranges
SELECT
    MIN(rating) AS Min_Rating,
    MAX(rating) AS Max_Rating,
    MIN(seller_rating) AS Min_Seller_Rating,
    MAX(seller_rating) AS Max_Seller_Rating
FROM dbo.Amazon_Data;

-- Check review count range and products with no reviews
SELECT
    MIN(review_count) AS Min_Reviews,
    MAX(review_count) AS Max_Reviews,
    COUNT(CASE WHEN review_count = 0 THEN 1 END) AS Zero_Reviews
FROM dbo.Amazon_Data;

-- Check stock range and products out of stock
SELECT
    MIN(stock) AS Min_Stock,
    MAX(stock) AS Max_Stock,
    COUNT(CASE WHEN stock = 0 THEN 1 END) AS Zero_Stock
FROM dbo.Amazon_Data;

-- Check shipping time range and order counts
SELECT
    MIN(shipping_time_days) AS Min_Shipping_Days,
    MAX(shipping_time_days) AS Max_Shipping_Days,
    COUNT(CASE WHEN shipping_time_days = 1 THEN 1 END) AS One_Day,
    COUNT(CASE WHEN shipping_time_days = 2 THEN 1 END) AS Two_Days,
    COUNT(CASE WHEN shipping_time_days = 3 THEN 1 END) AS Three_Days,
    COUNT(CASE WHEN shipping_time_days = 4 THEN 1 END) AS Four_Days,
    COUNT(CASE WHEN shipping_time_days = 5 THEN 1 END) AS Five_Days,
    COUNT(CASE WHEN shipping_time_days = 6 THEN 1 END) AS Six_Days
FROM dbo.Amazon_Data;


-- =====================================================
-- 03. DATA DISTRIBUTION
-- =====================================================

-- Count orders by delivery status
SELECT
    delivery_status,
    COUNT(*) AS Total_Orders
FROM dbo.Amazon_Data
GROUP BY delivery_status
ORDER BY Total_Orders DESC;

-- Count orders by payment method
SELECT
    payment_method,
    COUNT(*) AS Total_Payments
FROM dbo.Amazon_Data
GROUP BY payment_method
ORDER BY Total_Payments DESC;

-- Count orders by device
SELECT
    device,
    COUNT(*) AS Total_Orders
FROM dbo.Amazon_Data
GROUP BY device
ORDER BY Total_Orders DESC;

-- Count orders by location
SELECT
    location,
    COUNT(*) AS Total_Orders
FROM dbo.Amazon_Data
GROUP BY location
ORDER BY Total_Orders DESC;

-- Count orders by category and subcategory
SELECT
    category,
    subcategory,
    COUNT(*) AS Total_Orders
FROM dbo.Amazon_Data
GROUP BY category, subcategory
ORDER BY Total_Orders DESC;

-- Count orders by brand
SELECT
    brand,
    COUNT(*) AS Total_Orders
FROM dbo.Amazon_Data
GROUP BY brand
ORDER BY Total_Orders DESC;


-- =====================================================
-- 04. SELLER ANALYSIS
-- =====================================================

-- Find the top 10 sellers by order volume
SELECT TOP 10
    seller_id,
    COUNT(*) AS Total_Orders
FROM dbo.Amazon_Data
GROUP BY seller_id
ORDER BY Total_Orders DESC;

-- Calculate order volume statistics per seller
SELECT
    AVG(Total_Orders) AS Avg_Orders_Per_Seller,
    MIN(Total_Orders) AS Min_Orders_Per_Seller,
    MAX(Total_Orders) AS Max_Orders_Per_Seller
FROM (
    SELECT
        seller_id,
        COUNT(*) AS Total_Orders
    FROM dbo.Amazon_Data
    GROUP BY seller_id
) AS Seller_Stats;

-- Check the average seller rating range
SELECT
    MIN(Avg_Seller_Rating) AS Min_Seller_Rating,
    MAX(Avg_Seller_Rating) AS Max_Seller_Rating,
    AVG(Avg_Seller_Rating) AS Avg_Seller_Rating
FROM (
    SELECT
        seller_id,
        AVG(seller_rating) AS Avg_Seller_Rating
    FROM dbo.Amazon_Data
    GROUP BY seller_id
) AS Seller_Stats;


-- =====================================================
-- 05. SALES ANALYSIS
-- =====================================================

-- Analyze sales by category
SELECT
    category,
    SUM(final_price) AS Total_Sales,
    CAST(AVG(final_price) AS DECIMAL(18,2)) AS Avg_Order_Value,
    COUNT(*) AS Total_Orders
FROM dbo.Amazon_Data
GROUP BY category
ORDER BY Total_Sales DESC;

-- Analyze sales by brand
SELECT
    brand,
    SUM(final_price) AS Total_Sales
FROM dbo.Amazon_Data
GROUP BY brand
ORDER BY Total_Sales DESC;

-- Compare sales by category and brand
SELECT
    category,
    brand,
    SUM(final_price) AS Total_Sales
FROM dbo.Amazon_Data
GROUP BY category, brand
ORDER BY Total_Sales DESC;

-- Count unique products by category and brand
SELECT
    category,
    brand,
    COUNT(DISTINCT product_id) AS Unique_Products
FROM dbo.Amazon_Data
GROUP BY category, brand
ORDER BY category, Unique_Products DESC;

-- Analyze monthly sales and order volume
SELECT
    YEAR(purchase_date) AS Sales_Year,
    MONTH(purchase_date) AS Sales_Month,
    SUM(final_price) AS Total_Sales,
    COUNT(*) AS Total_Orders,
    AVG(final_price) AS Avg_Order_Value
FROM dbo.Amazon_Data
GROUP BY
    YEAR(purchase_date),
    MONTH(purchase_date)
ORDER BY
    Sales_Year,
    Sales_Month;

-- Calculate active dates and average daily orders per month
SELECT
    YEAR(purchase_date) AS Sales_Year,
    MONTH(purchase_date) AS Sales_Month,
    COUNT(*) AS Total_Orders,
    COUNT(DISTINCT CAST(purchase_date AS DATE)) AS Active_Days,
    CAST(
        COUNT(*) * 1.0 /
        NULLIF(COUNT(DISTINCT CAST(purchase_date AS DATE)), 0)
        AS DECIMAL(10,2)
    ) AS Avg_Daily_Orders
FROM dbo.Amazon_Data
GROUP BY
    YEAR(purchase_date),
    MONTH(purchase_date)
ORDER BY
    Sales_Year,
    Sales_Month;

-- Analyze sales by location
SELECT
    location,
    SUM(final_price) AS Total_Sales,
    COUNT(*) AS Total_Orders,
    CAST(AVG(final_price) AS DECIMAL(18,2)) AS Avg_Order_Value,
    CAST(
        SUM(final_price) * 100.0 /
        NULLIF((SELECT SUM(final_price) FROM dbo.Amazon_Data), 0)
        AS DECIMAL(10,2)
    ) AS Sales_Percentage
FROM dbo.Amazon_Data
GROUP BY location
ORDER BY Total_Sales DESC;


-- =====================================================
-- 06. RETURNS ANALYSIS
-- =====================================================

-- Count returned and non-returned orders
SELECT
    COUNT(CASE WHEN is_returned = 0 THEN 1 END) AS Not_Returned,
    COUNT(CASE WHEN is_returned = 1 THEN 1 END) AS Returned
FROM dbo.Amazon_Data;

-- Compare return flag with delivery status
SELECT
    delivery_status,
    is_returned,
    COUNT(*) AS Total_Orders
FROM dbo.Amazon_Data
GROUP BY delivery_status, is_returned
ORDER BY delivery_status, is_returned;

-- Calculate return rate by category
SELECT
    category,
    COUNT(*) AS Total_Orders,
    COUNT(CASE WHEN is_returned = 1 THEN 1 END) AS Returned,
    CAST(
        COUNT(CASE WHEN is_returned = 1 THEN 1 END) * 100.0
        / COUNT(*) AS DECIMAL(10,2)
    ) AS Return_Rate
FROM dbo.Amazon_Data
GROUP BY category
ORDER BY Return_Rate DESC;

-- Calculate return rate by location
SELECT
    location,
    COUNT(*) AS Total_Orders,
    COUNT(CASE WHEN is_returned = 1 THEN 1 END) AS Returned,
    CAST(
        COUNT(CASE WHEN is_returned = 1 THEN 1 END) * 100.0
        / COUNT(*) AS DECIMAL(10,2)
    ) AS Return_Rate
FROM dbo.Amazon_Data
GROUP BY location
ORDER BY Return_Rate DESC;

-- Calculate return rate by payment method
SELECT
    payment_method,
    COUNT(*) AS Total_Orders,
    COUNT(CASE WHEN is_returned = 1 THEN 1 END) AS Returned,
    CAST(
        COUNT(CASE WHEN is_returned = 1 THEN 1 END) * 100.0
        / COUNT(*) AS DECIMAL(10,2)
    ) AS Return_Rate
FROM dbo.Amazon_Data
GROUP BY payment_method
ORDER BY Return_Rate DESC;

-- Calculate return rate by device
SELECT
    device,
    COUNT(*) AS Total_Orders,
    COUNT(CASE WHEN is_returned = 1 THEN 1 END) AS Returned,
    CAST(
        COUNT(CASE WHEN is_returned = 1 THEN 1 END) * 100.0
        / COUNT(*) AS DECIMAL(10,2)
    ) AS Return_Rate
FROM dbo.Amazon_Data
GROUP BY device
ORDER BY Return_Rate DESC;

-- Calculate return rate by brand
SELECT
    brand,
    COUNT(*) AS Total_Orders,
    COUNT(CASE WHEN is_returned = 1 THEN 1 END) AS Returned,
    CAST(
        COUNT(CASE WHEN is_returned = 1 THEN 1 END) * 100.0
        / COUNT(*) AS DECIMAL(10,2)
    ) AS Return_Rate
FROM dbo.Amazon_Data
GROUP BY brand
ORDER BY Return_Rate DESC;

-- Find the top 10 sellers by return rate (minimum 50 orders)
SELECT TOP 10
    seller_id,
    COUNT(*) AS Total_Orders,
    COUNT(CASE WHEN is_returned = 1 THEN 1 END) AS Returned,
    CAST(
        COUNT(CASE WHEN is_returned = 1 THEN 1 END) * 100.0
        / COUNT(*) AS DECIMAL(10,2)
    ) AS Return_Rate
FROM dbo.Amazon_Data
GROUP BY seller_id
HAVING COUNT(*) >= 50
ORDER BY Return_Rate DESC;


-- =====================================================
-- 07. ADVANCED RETURNS ANALYSIS
-- =====================================================

-- Analyze return rate by rating group
SELECT
    CASE
        WHEN rating < 2.5 THEN 'Low'
        WHEN rating < 3.5 THEN 'Below Average'
        WHEN rating < 4.5 THEN 'Good'
        ELSE 'Excellent'
    END AS Rating_Group,
    COUNT(*) AS Total_Orders,
    COUNT(CASE WHEN is_returned = 1 THEN 1 END) AS Returned,
    CAST(
        COUNT(CASE WHEN is_returned = 1 THEN 1 END) * 100.0
        / COUNT(*) AS DECIMAL(10,2)
    ) AS Return_Rate
FROM dbo.Amazon_Data
GROUP BY
    CASE
        WHEN rating < 2.5 THEN 'Low'
        WHEN rating < 3.5 THEN 'Below Average'
        WHEN rating < 4.5 THEN 'Good'
        ELSE 'Excellent'
    END
ORDER BY Return_Rate DESC;

-- Analyze return rate by price group
SELECT
    CASE
        WHEN final_price < 1000 THEN 'Below 1000'
        WHEN final_price < 5000 THEN '1000 - 4999'
        WHEN final_price < 10000 THEN '5000 - 9999'
        ELSE '10000 and Above'
    END AS Price_Group,
    COUNT(*) AS Total_Orders,
    COUNT(CASE WHEN is_returned = 1 THEN 1 END) AS Returned,
    CAST(
        COUNT(CASE WHEN is_returned = 1 THEN 1 END) * 100.0
        / COUNT(*) AS DECIMAL(10,2)
    ) AS Return_Rate
FROM dbo.Amazon_Data
GROUP BY
    CASE
        WHEN final_price < 1000 THEN 'Below 1000'
        WHEN final_price < 5000 THEN '1000 - 4999'
        WHEN final_price < 10000 THEN '5000 - 9999'
        ELSE '10000 and Above'
    END
ORDER BY Return_Rate DESC;

-- Analyze return rate by shipping time group
SELECT
    CASE
        WHEN shipping_time_days <= 2 THEN '1-2 Days'
        WHEN shipping_time_days <= 4 THEN '3-4 Days'
        ELSE '5-6 Days'
    END AS Shipping_Time_Group,
    COUNT(*) AS Total_Orders,
    COUNT(CASE WHEN is_returned = 1 THEN 1 END) AS Returned,
    CAST(
        COUNT(CASE WHEN is_returned = 1 THEN 1 END) * 100.0
        / COUNT(*) AS DECIMAL(10,2)
    ) AS Return_Rate
FROM dbo.Amazon_Data
GROUP BY
    CASE
        WHEN shipping_time_days <= 2 THEN '1-2 Days'
        WHEN shipping_time_days <= 4 THEN '3-4 Days'
        ELSE '5-6 Days'
    END
ORDER BY Return_Rate DESC;

-- Analyze return rate for each shipping time
SELECT
    shipping_time_days,
    COUNT(*) AS Total_Orders,
    COUNT(CASE WHEN is_returned = 1 THEN 1 END) AS Returned,
    CAST(
        COUNT(CASE WHEN is_returned = 1 THEN 1 END) * 100.0
        / COUNT(*) AS DECIMAL(10,2)
    ) AS Return_Rate
FROM dbo.Amazon_Data
GROUP BY shipping_time_days
ORDER BY Return_Rate DESC;

-- Analyze return rate by rating group and shipping time
SELECT
    CASE
        WHEN rating < 2.5 THEN 'Low'
        WHEN rating < 3.5 THEN 'Below Average'
        WHEN rating < 4.5 THEN 'Good'
        ELSE 'Excellent'
    END AS Rating_Group,
    shipping_time_days,
    COUNT(*) AS Total_Orders,
    COUNT(CASE WHEN is_returned = 1 THEN 1 END) AS Returned,
    CAST(
        COUNT(CASE WHEN is_returned = 1 THEN 1 END) * 100.0
        / COUNT(*) AS DECIMAL(10,2)
    ) AS Return_Rate
FROM dbo.Amazon_Data
GROUP BY
    CASE
        WHEN rating < 2.5 THEN 'Low'
        WHEN rating < 3.5 THEN 'Below Average'
        WHEN rating < 4.5 THEN 'Good'
        ELSE 'Excellent'
    END,
    shipping_time_days
ORDER BY Return_Rate DESC;
