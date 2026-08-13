SELECT COUNT(*) AS total_orders, SUM(quantity) AS total_units_sold, ROUND(SUM(sales),2) AS total_sales, ROUND(SUM(profit),2) AS total_profit, ROUND(AVG(discount),2) AS average_discount FROM orders;
