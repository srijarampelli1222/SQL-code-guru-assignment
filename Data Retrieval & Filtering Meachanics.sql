SELECT
    product_name,
    wholesale_cost
FROM product_inventory
ORDER BY wholesale_cost DESC
LIMIT 3;
SELECT
    product_name,
    wholesale_cost
FROM product_inventory
ORDER BY wholesale_cost DESC
LIMIT 2 OFFSET 3;
