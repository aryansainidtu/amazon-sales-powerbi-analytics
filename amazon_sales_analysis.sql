-- Revenue by State
SELECT
    ship_state,
    SUM(amount) AS total_revenue
FROM amazon_sales
GROUP BY ship_state
ORDER BY total_revenue DESC;


-- Orders by Fulfillment Channel
SELECT
    fulfillment,
    COUNT(DISTINCT order_id) AS total_orders
FROM amazon_sales
GROUP BY fulfillment;


-- Cancellation Analysis
SELECT
    fulfillment,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN status = 'Cancelled' THEN 1 ELSE 0 END)
        AS cancelled_orders
FROM amazon_sales
GROUP BY fulfillment;