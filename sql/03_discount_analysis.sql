SELECT CASE WHEN discount=0 THEN '0%' WHEN discount<=0.20 THEN '1-20%' WHEN discount<=0.40 THEN '21-40%' ELSE 'Above 40%' END AS discount_range, COUNT(*) AS sales_records, ROUND(SUM(sales),2) AS total_sales, ROUND(SUM(profit),2) AS total_profit, ROUND(SUM(profit)/NULLIF(SUM(sales),0)*100,2) AS profit_margin_pct FROM orders GROUP BY 1 ORDER BY profit_margin_pct;

SELECT category, COUNT(*) AS sales_records, ROUND(SUM(sales),2) AS total_sales, ROUND(SUM(profit),2) AS total_profit, ROUND(SUM(profit)/NULLIF(SUM(sales),0)*100,2) AS profit_margin_pct FROM orders WHERE discount>0.40 GROUP BY category ORDER BY total_profit ASC;

SELECT sub_category, COUNT(*) AS sales_records, ROUND(SUM(sales),2) AS total_sales, ROUND(SUM(profit),2) AS total_profit, ROUND(SUM(profit)/NULLIF(SUM(sales),0)*100,2) AS profit_margin_pct FROM orders WHERE category='Office Supplies' AND discount>0.40 GROUP BY sub_category ORDER BY total_profit ASC;
