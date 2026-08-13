# Sales Analysis Using SQL

A PostgreSQL sales-analysis portfolio project using SQL to investigate sales, profitability, discounts, products, customers, time trends and returned orders.

## Tools
- PostgreSQL 17
- pgAdmin 4
- SQL
- Git/GitHub

## Dataset
The `orders` table contains 10,194 order-line records. A separate `returns` table contains 296 returned orders. Raw CSV files are not included; add the permitted dataset source/attribution before publishing.

## SQL concepts demonstrated
SELECT, WHERE, GROUP BY, ORDER BY, HAVING, CASE, aggregates, date extraction, subqueries, INNER JOIN, LEFT JOIN, CTEs, RANK(), PARTITION BY and calculated business metrics.

## Key findings
- Total sales: **$2,326,534.52**
- Total profit: **$292,297.46**
- Units sold: **38,654**
- Overall profit margin: **~12.56%**
- Technology sales: **$839,893.35**
- Furniture profit margin: **2.61%**
- Tables profit margin: **-8.53%**
- Orders with discounts above 40%: **-77.37% profit margin**
- Returned orders: **296**
- Returned-order sales: **$180,504.30 (7.76% of total sales)**
- Technology return rate: **7.88%**
- Top 3 product sales share: Technology **12.27%**, Office Supplies **9.06%**, Furniture **6.76%**

## Important interpretation note
The returns data identifies returned orders but does not contain refund amounts or post-return adjustments. Therefore, returned-order sales/profit are original order-line values associated with returned orders, not a calculated financial loss from returns.

## Structure
```text
Sales-Analysis-SQL/
├── README.md
├── sql/
│   ├── 01_overall_performance.sql
│   ├── 02_category_analysis.sql
│   ├── 03_discount_analysis.sql
│   ├── 04_time_analysis.sql
│   ├── 05_product_analysis.sql
│   ├── 06_customer_analysis.sql
│   ├── 07_return_analysis.sql
│   └── 08_advanced_analysis.sql
└── data/
    └── README.md
```

## Reproduction
Create a PostgreSQL database named `sales_analysis`, import the order data into `orders`, import the returns data into `returns`, then run the SQL files.
