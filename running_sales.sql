SELECT
    order_date,
    sales,
    SUM(sales) OVER (
        ORDER BY order_date
    ) AS running_total_sales
FROM task8_windows
ORDER BY order_date;
