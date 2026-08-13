SELECT category, COUNT(*) AS sales_records, SUM(quantity) AS units_sold, ROUND(SUM(sales),2) AS total_sales, ROUND(SUM(profit),2) AS total_profit, ROUND(SUM(profit)/NULLIF(SUM(sales),0)*100,2) AS profit_margin_pct FROM orders GROUP BY category ORDER BY total_sales DESC;

SELECT sub_category, SUM(quantity) AS units_sold, ROUND(SUM(sales),2) AS total_sales, ROUND(SUM(profit),2) AS total_profit, ROUND(SUM(profit)/NULLIF(SUM(sales),0)*100,2) AS profit_margin_pct FROM orders WHERE category='Furniture' GROUP BY sub_category ORDER BY total_profit ASC;
