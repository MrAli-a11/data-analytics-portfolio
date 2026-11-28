-- CTE (25 Nov - Day 9)

  -- [Easy] Basic CTE — Delivered Orders:
  WITH delivered_orders AS 
  (
    SELECT
      order_id,
      customer_name,
      city,
      amount
    FROM
      orders
    WHERE
      [status] = 'Delivered'
  )

  SELECT
    *
  FROM
    delivered_orders
  WHERE
    amount >= 10000;


-- [Easy] CTE + Filter — High-Value Cities
WITH high_value_cities AS 
(
  SELECT
    SUM(amount) AS total_revenue,
    city
  FROM
    orders
  GROUP BY
    city
)

SELECT
  city,
  total_revenue
FROM
  high_value_cities
WHERE
  total_revenue > 25000;



-- [Medium] CTE + Join — Customer Spend vs Average:
WITH customer_spend_vs_avg AS 
(
  -- 1. CALCULATE EACH CUSTOMERS TOTAL SPEND FROM ORDERJ
SELECT
  O.customer_id AS customer_id,
  C.customer_name AS customer_name,
  SUM(O.amount) AS total_spend
FROM
  orders_j O  

-- 2. JOIN WITH CUSTOMERJ - customer_id, customer_name
  JOIN
    customers_j C  
  ON O.customer_id = C.customer_id
  GROUP BY
    O.customer_id,
    C.customer_name
)

SELECT
  customer_name,
  total_spend,
  AVG(total_spend) OVER() AS avg_spend
FROM
  customer_spend_vs_avg;



-- [Medium] Multiple CTEs (CTE1, CTE2) — Top Categories:
-- 1. CTE 1: calculates total_sales per category from orders
WITH total_sales_per_cat AS 
(
  SELECT
    CAST(SUM(amount) AS INT) AS total_sales,
    category
  FROM
    orders
  GROUP BY
    category
),
-- 2. CTE 2: filters categories with total_sales > 15000
cat_above_total_sales_15000 AS
(
  SELECT  
    category,
    total_sales
  FROM
    total_sales_per_cat
  WHERE
    total_sales > 15000
)

SELECT
  cat_above_total_sales_15000.category,
  cat_above_total_sales_15000.total_sales
FROM
  cat_above_total_sales_15000
ORDER BY
  total_sales DESC;