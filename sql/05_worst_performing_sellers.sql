SELECT
    s.seller_id,
    COUNT(DISTINCT o.order_id) AS total_orders,
    -- Delay rate
    AVG(
        CASE
            WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date
            THEN 1.0 ELSE 0.0
        END
    ) AS delay_rate,
    -- Average review score
    AVG(r.review_score) AS avg_review_score
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN sellers s
    ON oi.seller_id = s.seller_id
LEFT JOIN reviews r
    ON o.order_id = r.order_id
WHERE o.order_status = 'delivered'
GROUP BY s.seller_id
-- Filter: only sellers with enough volume
HAVING COUNT(DISTINCT o.order_id) >= 20
-- Rank: worst sellers first
ORDER BY delay_rate DESC, avg_review_score ASC
LIMIT 10;
