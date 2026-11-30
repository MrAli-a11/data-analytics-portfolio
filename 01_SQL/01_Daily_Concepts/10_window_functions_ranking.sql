-- Day 10 Nov 28 Window Functions Part 1: ROW_NUMBER(), RANK(), DENSE_RANK()

-- Overall Amount Rank (ROW_NUMBER):
SELECT  
  order_id,
  customer_name,
  amount,
  ROW_NUMBER() OVER (ORDER BY amount DESC) AS overall_amountn_rank
FROM
  orders



-- Lowest Amount First (ROW_NUMBER ASC):
SELECT  
  order_id,
  category,
  amount,
  ROW_NUMBER() OVER (ORDER BY amount ASC) AS lowest_amount_first
FROM
  orders



-- City-Wise Amount Ranking (RANK):
SELECT  
  order_id,
  city,
  amount,
  RANK() OVER (PARTITION BY city ORDER BY amount DESC) AS city_rank
FROM
  orders



-- Category-Wise Dense Ranking (DENSE_RANK):
SELECT
  order_id,
  category,
  amount,
  DENSE_RANK() OVER (PARTITION BY category ORDER BY amount DESC) AS cat_dense_rank
FROM
  orders


-- Side-by-Side Comparison (ROW_NUMBER vs RANK vs DENSE_RANK):
SELECT
  *
FROM(
  SELECT
    order_id,
    category,
    amount,
    ROW_NUMBER() OVER (PARTITION BY category ORDER BY amount DESC) AS row_number,
    RANK() OVER (PARTITION BY category ORDER BY amount DESC) AS rank,
    DENSE_RANK() OVER (PARTITION BY category ORDER BY amount DESC) AS dense_rank
FROM
  orders
)t
WHERE
  ([row_number] <> [rank]) AND ([rank] <> [dense_rank])


-- Top 1 Order Per City (CTE + ROW_NUMBER):
WITH top1_order_per_city AS 
(
  SELECT  
    order_id,
    city,
    amount,
    ROW_NUMBER() OVER (PARTITION BY city ORDER BY amount DESC) AS city_rank
FROM
  orders
)
SELECT
  *
FROM
  top1_order_per_city
WHERE
  city_rank = 1



-- Top 2 Distinct Amounts Per Category (CTE + DENSE_RANK):
WITH top2_distinct_amount_cat AS 
(
  SELECT
    order_id,
    category,
    amount,
    DENSE_RANK() OVER (PARTITION BY category ORDER BY amount DESC) AS top_sales_per_cat
  FROM
    orders
)
SELECT
  *
FROM
  top2_distinct_amount_cat
WHERE
  top_sales_per_cat IN (1, 2)




-- Customer Order Sequence by Date (ROW_NUMBER on orders_j):
SELECT
  order_id,
  customer_name,
  order_date,
  amount,
  ROW_NUMBER() OVER (PARTITION BY customer_name ORDER BY order_date) AS order_seq
FROM
  orders



-- Customer's Latest Order Only (CTE + ROW_NUMBER):
WITH customer_latests_ord_only AS 
(
  SELECT
    customer_name,
    order_id,
    amount,
    order_date,
    ROW_NUMBER() OVER (PARTITION BY customer_name ORDER BY order_date DESC) AS date_rank
  FROM
    orders
)
SELECT
  *
FROM
  customer_latests_ord_only
WHERE
  date_rank = 1



-- Top 3 Highest Orders Overall With Ties (RANK):
SELECT
  *
FROM(
  SELECT
    order_id,
    customer_name,
    amount,
    RANK() OVER (ORDER BY amount DESC) AS amount_rank
  FROM
    orders
)t 
WHERE
  amount_rank <= 3
  