SELECT
    c.customer_id,
    c.customer_name,
    c.market_segment,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COALESCE(SUM(l.extended_price * (1 - l.discount)), 0) AS net_revenue
FROM {{ ref('silver_customer') }} c
LEFT JOIN {{ ref('silver_orders') }} o
    ON c.customer_id = o.customer_id
LEFT JOIN {{ ref('silver_line_items') }} l
    ON o.order_id = l.order_id
GROUP BY 1, 2, 3
