use custom
select * from task8_windows

SELECT
    customer_id,
    SUM(sales) AS total_sales
FROM task8_windows
GROUP BY customer_ids
ORDER BY total_sales DESC;
