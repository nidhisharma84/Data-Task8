SELECT
    region,
    customer_id,
    SUM(sales) AS total_sales,
    RANK() OVER (
        PARTITION BY region
        ORDER BY SUM(sales) DESC
    ) AS sales_rank
FROM task8_windows
GROUP BY region, customer_id
ORDER BY region, sales_rank;

SELECT
    region,
    customer_id,
    SUM(sales) AS total_sales,
    DENSE_RANK() OVER (
        PARTITION BY region
        ORDER BY SUM(sales) DESC
    ) AS sales_dense_rank
FROM task8_windows
GROUP BY region, customer_id
ORDER BY region, sales_dense_rank;

