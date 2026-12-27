SELECT
    COUNT(DISTINCT o.order_id) AS total_orders,
    -- Delay rate (overall)
    AVG(
        CASE
            WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date
            THEN 1.0 ELSE 0.0
        END
    ) AS delay_rate,
    -- Average review score
    AVG(r.review_score) AS avg_review_score,
    -- Average order value (optional KPI)
    AVG(oi.price) AS avg_order_value
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
LEFT JOIN reviews r
    ON o.order_id = r.order_id
WHERE o.order_status = 'delivered';
