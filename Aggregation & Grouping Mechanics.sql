SELECT * FROM analytical_sales;
SELECT
    SUM(total_revenue) AS total_sales,
    AVG(total_revenue) AS average_sales,
    COUNT(*) AS total_transactions,
    MAX(total_revenue) AS highest_revenue,
    MIN(total_revenue) AS lowest_revenue
FROM analytical_sales;
SELECT
    COUNT(DISTINCT product_category) AS unique_categories
FROM analytical_sales;
SELECT
    product_category,
    SUM(total_revenue) AS category_revenue,
    SUM(units_sold) AS total_units
FROM analytical_sales
GROUP BY product_category;
SELECT
    product_category,
    SUM(total_revenue) AS category_revenue
FROM analytical_sales
GROUP BY product_category
ORDER BY category_revenue DESC;
SELECT
    transaction_id,
    product_category,
    units_sold,
    total_revenue
FROM analytical_sales
WHERE units_sold > 1;
SELECT
    product_category,
    SUM(total_revenue) AS category_revenue
FROM analytical_sales
GROUP BY product_category
HAVING SUM(total_revenue) > 300
ORDER BY category_revenue DESC;
SELECT
    product_category,
    SUM(total_revenue) AS category_revenue
FROM analytical_sales
WHERE units_sold > 1
GROUP BY product_category
HAVING SUM(total_revenue) > 250
ORDER BY category_revenue DESC;
SELECT
    product_category,
    SUM(total_revenue) AS category_revenue
FROM analytical_sales
WHERE units_sold > 1
GROUP BY product_category
HAVING SUM(total_revenue) > 250
ORDER BY category_revenue DESC
LIMIT 2;
SELECT
    product_category,
    transaction_id,
    SUM(total_revenue) AS category_revenue
FROM analytical_sales
GROUP BY product_category;
SELECT
    product_category,
    SUM(total_revenue) AS category_revenue
FROM analytical_sales
GROUP BY product_category;
