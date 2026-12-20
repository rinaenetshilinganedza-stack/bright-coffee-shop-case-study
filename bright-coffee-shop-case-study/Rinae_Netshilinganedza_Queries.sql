-- Source table: workspace.default.Brightlearn_Coffee_Sales, uploaded from cleaned_sales.csv.
-- PURCHASE_DATE should be a date, with numeric revenue and item counts.

-- Q1. Add revenue and items across the full period.
SELECT
    SUM(TOTAL_REVENUE) AS total_revenue,
    SUM(NUMBER_OF_SALES) AS total_items_sold
FROM workspace.default.Brightlearn_Coffee_Sales;

-- Q2. Rank product categories by revenue. The first and last rows show the extremes.
SELECT
    PRODUCT_CATEGORY AS product_category,
    SUM(TOTAL_REVENUE) AS revenue,
    SUM(NUMBER_OF_SALES) AS items_sold
FROM workspace.default.Brightlearn_Coffee_Sales
GROUP BY PRODUCT_CATEGORY
ORDER BY revenue DESC, product_category;

-- Q2. Compare revenue and items across product types.
SELECT
    PRODUCT_CATEGORY AS product_category,
    PRODUCT_TYPE AS product_type,
    SUM(TOTAL_REVENUE) AS revenue,
    SUM(NUMBER_OF_SALES) AS items_sold
FROM workspace.default.Brightlearn_Coffee_Sales
GROUP BY PRODUCT_CATEGORY, PRODUCT_TYPE
ORDER BY revenue DESC, product_type;

-- Q2. Compare individual products, keeping their type and category visible.
SELECT
    PRODUCT_CATEGORY AS product_category,
    PRODUCT_TYPE AS product_type,
    PRODUCT_DETAIL AS product,
    SUM(TOTAL_REVENUE) AS revenue,
    SUM(NUMBER_OF_SALES) AS items_sold
FROM workspace.default.Brightlearn_Coffee_Sales
GROUP BY PRODUCT_CATEGORY, PRODUCT_TYPE, PRODUCT_DETAIL
ORDER BY revenue DESC, product;

-- Q3. Compare the five time buckets, with the highest revenue first.
SELECT
    TIME_BUCKETS AS time_bucket,
    SUM(TOTAL_REVENUE) AS revenue,
    SUM(NUMBER_OF_SALES) AS items_sold
FROM workspace.default.Brightlearn_Coffee_Sales
GROUP BY TIME_BUCKETS
ORDER BY revenue DESC, time_bucket;

-- Q3. Compare the hours. Each hour starts at the whole hour shown.
SELECT
    HOUR_OF_DAY AS hour_of_day,
    SUM(TOTAL_REVENUE) AS revenue,
    SUM(NUMBER_OF_SALES) AS items_sold
FROM workspace.default.Brightlearn_Coffee_Sales
GROUP BY HOUR_OF_DAY
ORDER BY revenue DESC, hour_of_day;

-- Q4. Compare weekday and weekend totals and divide by the number of dates in each group.
WITH day_groups AS (
    SELECT
        PURCHASE_DATE,
        CASE WHEN DAY_NAME IN ('Sat', 'Sun') THEN 'Weekend' ELSE 'Weekday' END AS day_group,
        TOTAL_REVENUE,
        NUMBER_OF_SALES
    FROM workspace.default.Brightlearn_Coffee_Sales
)
SELECT
    day_group,
    COUNT(DISTINCT PURCHASE_DATE) AS dates_with_sales,
    SUM(TOTAL_REVENUE) AS revenue,
    SUM(NUMBER_OF_SALES) AS items_sold,
    ROUND(SUM(TOTAL_REVENUE) / COUNT(DISTINCT PURCHASE_DATE), 2) AS revenue_per_day,
    ROUND(SUM(NUMBER_OF_SALES) * 1.0 / COUNT(DISTINCT PURCHASE_DATE), 2) AS items_per_day
FROM day_groups
GROUP BY day_group
ORDER BY day_group;

-- Q4. Compare named days by revenue, items and their daily averages.
SELECT
    DAY_NAME AS day_name,
    COUNT(DISTINCT PURCHASE_DATE) AS dates_with_sales,
    SUM(TOTAL_REVENUE) AS revenue,
    SUM(NUMBER_OF_SALES) AS items_sold,
    ROUND(SUM(TOTAL_REVENUE) / COUNT(DISTINCT PURCHASE_DATE), 2) AS revenue_per_day,
    ROUND(SUM(NUMBER_OF_SALES) * 1.0 / COUNT(DISTINCT PURCHASE_DATE), 2) AS items_per_day
FROM workspace.default.Brightlearn_Coffee_Sales
GROUP BY DAY_NAME
ORDER BY revenue DESC, day_name;

-- Q5. Summarise each month and use LAG to compare with the previous month.
WITH monthly_sales AS (
    SELECT
        MONTH_ID AS month_id,
        NAME_OF_MONTH AS month_name,
        SUM(TOTAL_REVENUE) AS revenue,
        SUM(NUMBER_OF_SALES) AS items_sold
    FROM workspace.default.Brightlearn_Coffee_Sales
    GROUP BY MONTH_ID, NAME_OF_MONTH
),
previous_month AS (
    SELECT
        month_id,
        month_name,
        revenue,
        items_sold,
        LAG(revenue) OVER (ORDER BY month_id) AS previous_revenue,
        LAG(items_sold) OVER (ORDER BY month_id) AS previous_items
    FROM monthly_sales
)
SELECT
    month_id,
    month_name,
    revenue,
    items_sold,
    ROUND(100.0 * (revenue - previous_revenue) / NULLIF(previous_revenue, 0), 2) AS revenue_mom_pct,
    ROUND(100.0 * (items_sold - previous_items) / NULLIF(previous_items, 0), 2) AS items_mom_pct
FROM previous_month
ORDER BY month_id;

-- Q6. Compare the three stores by revenue, volume and average revenue per item.
SELECT
    STORE_LOCATION AS store,
    SUM(TOTAL_REVENUE) AS revenue,
    SUM(NUMBER_OF_SALES) AS items_sold,
    ROUND(SUM(TOTAL_REVENUE) / SUM(NUMBER_OF_SALES), 2) AS revenue_per_item
FROM workspace.default.Brightlearn_Coffee_Sales
GROUP BY STORE_LOCATION
ORDER BY revenue DESC, store;
