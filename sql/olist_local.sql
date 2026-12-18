-- ============================================
-- Olist E-Commerce SQL Analysis Project
-- Table: ORDER_MASTER_PROCESSED (96,478 rows)
-- ============================================

-- 1. Total Revenue, Orders & Average Review Score
SELECT 
    COUNT(*) AS total_orders,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(AVG(review_score), 2) AS avg_review_score,
    ROUND(AVG(delivery_days), 2) AS avg_delivery_days
FROM ORDER_MASTER_PROCESSED;

-- 2. Late Delivery Rate (%)
SELECT 
    is_late,
    COUNT(*) AS order_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2) AS percentage
FROM ORDER_MASTER_PROCESSED
GROUP BY is_late;

-- 3. Top 5 States by Revenue
SELECT 
    customer_state,
    COUNT(*) AS total_orders,
    ROUND(SUM(revenue), 2) AS total_revenue
FROM ORDER_MASTER_PROCESSED
GROUP BY customer_state
ORDER BY total_revenue DESC
FETCH FIRST 5 ROWS ONLY;

-- 4. Monthly Revenue Trend
SELECT 
    month,
    COUNT(*) AS total_orders,
    ROUND(SUM(revenue), 2) AS monthly_revenue
FROM ORDER_MASTER_PROCESSED
GROUP BY month
ORDER BY month;

-- 5. Late Delivery vs Review Score
SELECT 
    is_late,
    COUNT(*) AS total_orders,
    ROUND(AVG(review_score), 2) AS avg_review_score
FROM ORDER_MASTER_PROCESSED
GROUP BY is_late
ORDER BY is_late NULLS LAST;