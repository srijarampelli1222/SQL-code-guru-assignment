SET search_path TO module9;
SELECT * FROM orders;
SELECT
    order_id,
    order_amount,
    CASE
        WHEN order_amount >= 150
            THEN 'Premium Priority'
        WHEN order_amount >= 50
            THEN 'Standard Shipping'
        ELSE 'Budget Processing'
    END AS shipping_tier
FROM orders;
SELECT
    order_id,
    order_quantity,
    CASE
        WHEN order_quantity > 5
            THEN 'Bulk Purchase'
        WHEN order_quantity BETWEEN 2 AND 5
            THEN 'Standard Purchase'
        ELSE 'Single Item'
    END AS purchase_type
FROM orders;
SELECT
    order_id,
    promo_code,
    COALESCE(promo_code, 'NO_PROMO')
        AS cleaned_promo_code
FROM orders;
SELECT
    order_id,
    order_timestamp,
    EXTRACT(YEAR FROM order_timestamp) AS order_year,
    EXTRACT(MONTH FROM order_timestamp) AS order_month,
    EXTRACT(HOUR FROM order_timestamp) AS order_hour
FROM orders;
SELECT
    EXTRACT(MONTH FROM order_timestamp) AS isolated_month,
    SUM(order_amount) AS monthly_gross_revenue
FROM orders
GROUP BY EXTRACT(MONTH FROM order_timestamp)
ORDER BY isolated_month ASC;
SELECT
    order_id,
    order_timestamp,
    order_timestamp + INTERVAL '7 days' AS expected_delivery
FROM orders;

