SELECT segment,COUNT(DISTINCT customer_id) AS unique_customers,COUNT(*) AS sales_records,SUM(quantity) AS units_sold,ROUND(SUM(sales),2) AS total_sales,ROUND(SUM(profit),2) AS total_profit,ROUND(SUM(profit)/NULLIF(SUM(sales),0)*100,2) AS profit_margin_pct FROM orders GROUP BY segment ORDER BY total_profit DESC;

SELECT customer_id,customer_name,segment,COUNT(DISTINCT order_id) AS total_orders,ROUND(SUM(sales),2) AS total_sales,ROUND(SUM(profit),2) AS total_profit FROM orders GROUP BY customer_id,customer_name,segment ORDER BY total_profit DESC LIMIT 10;
