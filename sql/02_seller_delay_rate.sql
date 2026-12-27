SELECT
    s.seller_id,
    -- Total delivered orders per seller
    COUNT(DISTINCT o.order_id) AS total_orders,
    -- Delay rate (percentage of delayed orders)
    AVG(
        CASE
            WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date
            THEN 1.0 ELSE 0.0
        END
    ) AS delay_rate,
    -- Average delay in days (only for delayed orders)
    AVG(
        CASE
            WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date
            THEN julianday(o.order_delivered_customer_date) - julianday(o.order_estimated_delivery_date)
            ELSE NULL
        END
    ) AS avg_delay_days
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN sellers s
    ON oi.seller_id = s.seller_id
WHERE o.order_status = 'delivered'
GROUP BY s.seller_id
HAVING COUNT(DISTINCT o.order_id) >= 10  -- optional: filter small sellers
ORDER BY delay_rate DESC;
