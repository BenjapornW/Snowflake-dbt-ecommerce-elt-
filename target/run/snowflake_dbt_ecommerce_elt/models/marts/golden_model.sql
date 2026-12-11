
  
    

        create or replace transient table ECOMMERCE_DB.DEV.golden_model
         as
        (SELECT
    c.customer_id,
    c.customer_name,
    c.market_segment,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COALESCE(SUM(l.extended_price * (1 - l.discount)), 0) AS net_revenue
FROM ECOMMERCE_DB.DEV.silver_customer c
LEFT JOIN ECOMMERCE_DB.DEV.silver_orders o
    ON c.customer_id = o.customer_id
LEFT JOIN ECOMMERCE_DB.DEV.silver_line_items l
    ON o.order_id = l.order_id
GROUP BY 1, 2, 3
        );
      
  