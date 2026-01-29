SELECT
    region,
    customer_id,
    SUM(sales) AS total_sales,
    ROW_NUMBER() OVER (
        PARTITION BY region
        ORDER BY SUM(sales) DESC
    ) AS sales_rank
FROM task8_windows
GROUP BY region, customer_id
ORDER BY region, sales_rank;
