
  
    

        create or replace transient table ECOMMERCE_DB.DEV.silver_customer
         as
        (SELECT
    c_custkey AS customer_id,
    c_name AS customer_name,
    c_nationkey AS nation_id,
    c_acctbal AS account_balance,
    c_mktsegment AS market_segment
FROM SNOWFLAKE_SAMPLE_DATA.TPCH_SF1.customer
        );
      
  