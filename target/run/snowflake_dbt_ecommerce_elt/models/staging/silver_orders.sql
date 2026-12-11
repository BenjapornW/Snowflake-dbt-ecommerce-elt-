
  
    

        create or replace transient table ECOMMERCE_DB.DEV.silver_orders
         as
        (SELECT
    o_orderkey AS order_id,
    o_custkey AS customer_id,
    o_orderstatus AS order_status,
    o_totalprice AS total_price,
    o_orderdate AS order_date
FROM SNOWFLAKE_SAMPLE_DATA.TPCH_SF1.orders
        );
      
  