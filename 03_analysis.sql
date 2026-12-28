-- monthly revenue
WITH monthly AS (
  SELECT DATE_TRUNC('month', o.order_purchase_timestamp)::date AS month,
         COUNT(DISTINCT o.order_id) AS orders, SUM(i.price) AS revenue
  FROM orders o JOIN order_items i USING (order_id)
  WHERE o.order_status = 'delivered'
    AND o.order_purchase_timestamp >= '2017-01-01' AND o.order_purchase_timestamp < '2018-09-01'
  GROUP BY 1)
SELECT month, orders, revenue,
       ROUND(100.0 * (revenue - LAG(revenue) OVER (ORDER BY month))
             / NULLIF(LAG(revenue) OVER (ORDER BY month), 0), 1) AS growth_pct
FROM monthly ORDER BY month;

-- top categories
SELECT COALESCE(c.category_english, p.product_category_name, 'unknown') AS category,
       SUM(i.price) AS revenue,
       ROUND(100.0 * SUM(i.price) / SUM(SUM(i.price)) OVER (), 1) AS revenue_share_pct,
       RANK() OVER (ORDER BY SUM(i.price) DESC) AS revenue_rank
FROM order_items i
JOIN orders o USING (order_id)
JOIN products p USING (product_id)
LEFT JOIN categories c USING (product_category_name)
WHERE o.order_status = 'delivered'
GROUP BY 1 ORDER BY revenue DESC LIMIT 10;

-- late vs review
WITH score AS (
  SELECT order_id, AVG(review_score) AS score FROM reviews GROUP BY order_id)
SELECT CASE WHEN o.order_delivered_customer_date::date > o.order_estimated_delivery_date::date
            THEN 'Late' ELSE 'On time' END AS delivery,
       COUNT(*) AS orders, ROUND(AVG(s.score), 2) AS avg_score,
       ROUND(100.0 * AVG((s.score <= 2)::int), 1) AS low_score_pct
FROM orders o JOIN score s USING (order_id)
WHERE o.order_status = 'delivered' AND o.order_delivered_customer_date IS NOT NULL
GROUP BY 1 ORDER BY 1;

-- late by state
SELECT c.state, COUNT(*) AS orders,
  ROUND(100.0 * AVG((o.order_delivered_customer_date::date > o.order_estimated_delivery_date::date)::int), 1) AS late_pct
FROM orders o JOIN customers c USING (customer_id)
WHERE o.order_status = 'delivered' AND o.order_delivered_customer_date IS NOT NULL
GROUP BY c.state HAVING COUNT(*) >= 500
ORDER BY late_pct DESC;

-- repeat customers
WITH per_customer AS (
  SELECT c.customer_unique_id, COUNT(*) AS orders
  FROM orders o JOIN customers c USING (customer_id)
  WHERE o.order_status = 'delivered' GROUP BY 1)
SELECT COUNT(*) AS customers, COUNT(*) FILTER (WHERE orders > 1) AS repeat_customers,
       ROUND(100.0 * COUNT(*) FILTER (WHERE orders > 1) / COUNT(*), 1) AS repeat_pct
FROM per_customer;
