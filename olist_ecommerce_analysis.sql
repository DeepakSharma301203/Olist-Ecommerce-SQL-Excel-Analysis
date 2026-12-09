SELECT 
    COUNT(DISTINCT o.order_id) AS total_delivered_orders,
    ROUND(SUM(oi.price), 2) AS total_product_revenue,
    ROUND(SUM(oi.freight_value), 2) AS total_shipping_revenue,
    ROUND(SUM(oi.price) / COUNT(DISTINCT o.order_id), 2) AS avg_order_value
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered';


WITH monthly_revenue AS (
    SELECT 
        TO_CHAR(o.order_purchase_timestamp, 'YYYY-MM') AS order_month,
        ROUND(SUM(oi.price), 2) AS revenue
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY 1
)
SELECT 
    order_month,
    revenue,
    LAG(revenue) OVER (ORDER BY order_month) AS prev_month_revenue,
    ROUND(
        ((revenue - LAG(revenue) OVER (ORDER BY order_month)) / 
        LAG(revenue) OVER (ORDER BY order_month)) * 100, 2
    ) AS mom_growth_pct
FROM monthly_revenue
ORDER BY order_month;


WITH category_rev AS (
    SELECT 
        COALESCE(p.product_category_name, 'Unknown') AS category,
        ROUND(SUM(oi.price), 2) AS total_revenue
    FROM order_items oi
    JOIN orders o ON oi.order_id = o.order_id
    LEFT JOIN products p ON oi.product_id = p.product_id
    WHERE o.order_status = 'delivered'
    GROUP BY 1
)
SELECT 
    category,
    total_revenue,
    ROUND((total_revenue / SUM(total_revenue) OVER()) * 100, 2) AS revenue_share_pct
FROM category_rev
ORDER BY total_revenue DESC
LIMIT 5;


SELECT 
    c.customer_state,
    COUNT(o.order_id) AS total_orders,
    ROUND(AVG(EXTRACT(EPOCH FROM (o.order_delivered_customer_date - o.order_purchase_timestamp)) / 86400), 1) AS avg_delivery_days,
    ROUND(
        (COUNT(*) FILTER (WHERE o.order_delivered_customer_date > o.order_estimated_delivery_date)::NUMERIC / 
        COUNT(*)) * 100, 2
    ) AS late_delivery_pct
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered' 
  AND o.order_delivered_customer_date IS NOT NULL
GROUP BY c.customer_state
HAVING COUNT(o.order_id) > 500
ORDER BY late_delivery_pct DESC;


SELECT 
    CASE 
        WHEN o.order_delivered_carrier_date > oi.shipping_limit_date THEN 'Late Seller Dispatch'
        ELSE 'On-Time Seller Dispatch'
    END AS dispatch_status,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(
        (COUNT(DISTINCT o.order_id) FILTER (WHERE o.order_delivered_customer_date > o.order_estimated_delivery_date)::NUMERIC / 
        COUNT(DISTINCT o.order_id)) * 100, 2
    ) AS final_late_delivery_pct
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_carrier_date IS NOT NULL
  AND o.order_delivered_customer_date IS NOT NULL
GROUP BY 1;
