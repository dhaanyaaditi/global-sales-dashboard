-- ================================================================
-- Global Sales Analysis: SQL Queries
-- ================================================================
-- Author: K D Dhaanya Aditi | IIT Delhi, Engineering Physics
-- Dataset: E-commerce sales data (orders, products, customers)
-- ================================================================

-- ----------------------------------------------------------------
-- TABLE SCHEMA (for reference)
-- ----------------------------------------------------------------
-- orders(order_id, customer_id, order_date, region, category,
--         product_name, quantity, unit_price, discount, profit)
-- customers(customer_id, customer_name, segment, country)
-- ----------------------------------------------------------------


-- ================================================================
-- 1. TOTAL REVENUE BY REGION
-- ================================================================
SELECT
    region,
    ROUND(SUM(quantity * unit_price * (1 - discount)), 2) AS total_revenue,
    COUNT(DISTINCT order_id)                               AS total_orders,
    ROUND(AVG(quantity * unit_price * (1 - discount)), 2) AS avg_order_value
FROM orders
GROUP BY region
ORDER BY total_revenue DESC;


-- ================================================================
-- 2. CATEGORY-WISE PROFIT ANALYSIS
-- ================================================================
SELECT
    category,
    ROUND(SUM(profit), 2)                                          AS total_profit,
    ROUND(SUM(quantity * unit_price * (1 - discount)), 2)          AS total_revenue,
    ROUND(SUM(profit) / SUM(quantity * unit_price * (1 - discount)) * 100, 2) AS profit_margin_pct
FROM orders
GROUP BY category
ORDER BY total_profit DESC;


-- ================================================================
-- 3. YEAR-OVER-YEAR (YoY) REVENUE GROWTH BY REGION
-- ================================================================
WITH yearly_revenue AS (
    SELECT
        region,
        YEAR(order_date)                                          AS yr,
        ROUND(SUM(quantity * unit_price * (1 - discount)), 2)    AS revenue
    FROM orders
    GROUP BY region, YEAR(order_date)
),
yoy AS (
    SELECT
        curr.region,
        curr.yr,
        curr.revenue                                              AS current_revenue,
        prev.revenue                                              AS prev_revenue,
        ROUND((curr.revenue - prev.revenue) / prev.revenue * 100, 2) AS yoy_growth_pct
    FROM yearly_revenue curr
    LEFT JOIN yearly_revenue prev
        ON curr.region = prev.region AND curr.yr = prev.yr + 1
)
SELECT * FROM yoy
WHERE prev_revenue IS NOT NULL
ORDER BY region, yr;


-- ================================================================
-- 4. TOP 10 MOST PROFITABLE PRODUCTS
-- ================================================================
SELECT
    product_name,
    category,
    ROUND(SUM(profit), 2)           AS total_profit,
    SUM(quantity)                   AS units_sold,
    ROUND(AVG(discount) * 100, 1)   AS avg_discount_pct
FROM orders
GROUP BY product_name, category
ORDER BY total_profit DESC
LIMIT 10;


-- ================================================================
-- 5. MONTHLY REVENUE TREND (for time-series visualisation)
-- ================================================================
SELECT
    YEAR(order_date)                                            AS yr,
    MONTH(order_date)                                           AS mo,
    DATE_FORMAT(order_date, '%Y-%m')                            AS year_month,
    ROUND(SUM(quantity * unit_price * (1 - discount)), 2)       AS monthly_revenue,
    ROUND(SUM(profit), 2)                                       AS monthly_profit,
    COUNT(DISTINCT order_id)                                    AS order_count
FROM orders
GROUP BY yr, mo, year_month
ORDER BY yr, mo;


-- ================================================================
-- 6. CUSTOMER SEGMENT ANALYSIS
-- ================================================================
SELECT
    c.segment,
    COUNT(DISTINCT o.customer_id)                               AS customer_count,
    ROUND(SUM(o.quantity * o.unit_price * (1 - o.discount)), 2) AS total_revenue,
    ROUND(SUM(o.profit), 2)                                     AS total_profit,
    ROUND(SUM(o.profit) /
          SUM(o.quantity * o.unit_price * (1 - o.discount)) * 100, 2) AS profit_margin_pct
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.segment
ORDER BY total_revenue DESC;


-- ================================================================
-- 7. DISCOUNT IMPACT ON PROFIT (correlation analysis)
-- ================================================================
SELECT
    CASE
        WHEN discount = 0          THEN '0% (No discount)'
        WHEN discount <= 0.10      THEN '1-10%'
        WHEN discount <= 0.20      THEN '11-20%'
        WHEN discount <= 0.30      THEN '21-30%'
        ELSE '30%+'
    END                                                         AS discount_bucket,
    COUNT(*)                                                    AS order_count,
    ROUND(AVG(profit), 2)                                       AS avg_profit,
    ROUND(SUM(profit), 2)                                       AS total_profit,
    ROUND(AVG(quantity * unit_price * (1 - discount)), 2)       AS avg_revenue
FROM orders
GROUP BY discount_bucket
ORDER BY avg_profit DESC;


-- ================================================================
-- 8. REGIONAL PERFORMANCE DASHBOARD VIEW
--    (single query powering the Tableau dashboard)
-- ================================================================
SELECT
    o.region,
    c.segment,
    o.category,
    YEAR(o.order_date)                                          AS yr,
    MONTH(o.order_date)                                         AS mo,
    ROUND(SUM(o.quantity * o.unit_price * (1 - o.discount)), 2) AS revenue,
    ROUND(SUM(o.profit), 2)                                     AS profit,
    COUNT(DISTINCT o.order_id)                                  AS orders,
    SUM(o.quantity)                                             AS units_sold
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY o.region, c.segment, o.category, yr, mo
ORDER BY yr, mo, o.region;
