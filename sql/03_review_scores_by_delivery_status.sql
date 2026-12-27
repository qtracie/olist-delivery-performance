SELECT
    CASE
        WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date
        THEN 'Delayed'
        ELSE 'On Time'
    END AS delivery_status,
    COUNT(DISTINCT o.order_id) AS total_orders,
    -- Average review score
    AVG(r.review_score) AS avg_review_score,
    -- % of low ratings (1–2 stars)
    AVG(
        CASE
            WHEN r.review_score <= 2 THEN 1.0 ELSE 0.0
        END
    ) AS low_rating_rate
FROM orders o
LEFT JOIN reviews r
    ON o.order_id = r.order_id
WHERE o.order_status = 'delivered'
GROUP BY delivery_status;
