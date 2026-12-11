SELECT
    l_orderkey AS order_id,
    l_partkey AS part_id,
    l_linenumber AS line_number,
    l_quantity AS quantity,
    l_extendedprice AS extended_price,
    l_discount AS discount
FROM {{ source('tpch_raw', 'lineitem') }}
