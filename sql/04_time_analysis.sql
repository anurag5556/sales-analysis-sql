SELECT EXTRACT(YEAR FROM order_date) AS sales_year, COUNT(*) AS sales_records, ROUND(SUM(sales),2) AS total_sales, ROUND(SUM(profit),2) AS total_profit, ROUND(SUM(profit)/NULLIF(SUM(sales),0)*100,2) AS profit_margin_pct FROM orders GROUP BY 1 ORDER BY 1;

SELECT EXTRACT(YEAR FROM order_date) AS sales_year, EXTRACT(MONTH FROM order_date) AS sales_month, ROUND(SUM(sales),2) AS total_sales, ROUND(SUM(profit),2) AS total_profit FROM orders GROUP BY 1,2 ORDER BY 1,2;

SELECT sales_year, sales_month, ROUND(total_sales,2) AS total_sales, ROUND(total_profit,2) AS total_profit FROM (SELECT EXTRACT(YEAR FROM order_date) AS sales_year, EXTRACT(MONTH FROM order_date) AS sales_month, SUM(sales) AS total_sales, SUM(profit) AS total_profit FROM orders GROUP BY 1,2) monthly ORDER BY total_sales DESC LIMIT 10;
