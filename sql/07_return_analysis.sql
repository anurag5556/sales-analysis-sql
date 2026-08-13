SELECT COUNT(DISTINCT r.order_id) AS returned_orders,COUNT(DISTINCT o.order_id) AS matched_orders FROM orders o INNER JOIN returns r ON o.order_id=r.order_id WHERE r.returned='Yes';

WITH returned_orders AS (SELECT DISTINCT order_id FROM returns WHERE returned='Yes') SELECT COUNT(DISTINCT o.order_id) AS returned_orders,ROUND(SUM(o.sales),2) AS returned_sales,ROUND(SUM(o.profit),2) AS returned_profit,ROUND(SUM(o.sales)/(SELECT SUM(sales) FROM orders)*100,2) AS pct_of_total_sales FROM orders o JOIN returned_orders r ON o.order_id=r.order_id;

WITH order_returns AS (SELECT DISTINCT order_id FROM returns WHERE returned='Yes') SELECT o.category,COUNT(DISTINCT o.order_id) AS total_orders,COUNT(DISTINCT r.order_id) AS returned_orders,ROUND(COUNT(DISTINCT r.order_id)::numeric/NULLIF(COUNT(DISTINCT o.order_id),0)*100,2) AS return_rate_pct FROM orders o LEFT JOIN order_returns r ON o.order_id=r.order_id GROUP BY o.category ORDER BY return_rate_pct DESC;
