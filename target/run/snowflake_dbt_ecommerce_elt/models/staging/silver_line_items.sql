
  
    

        create or replace transient table ECOMMERCE_DB.DEV.silver_line_items
         as
        (SELECT
    l_orderkey AS order_id,
    l_partkey AS part_id,
    l_linenumber AS line_number,
    l_quantity AS quantity,
    l_extendedprice AS extended_price,
    l_discount AS discount
FROM SNOWFLAKE_SAMPLE_DATA.TPCH_SF1.lineitem
        );
      
  