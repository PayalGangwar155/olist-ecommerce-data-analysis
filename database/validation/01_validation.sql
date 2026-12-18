-- ============================================
-- Validation Script: ORDER_MASTER_PROCESSED
-- Purpose: Verify total row count & sample rows
-- ============================================

-- 1. Total row count check
SELECT COUNT(*) AS total_rows
FROM ORDER_MASTER_PROCESSED;

-- 2. Sample rows check
SELECT *
FROM ORDER_MASTER_PROCESSED
FETCH FIRST 5 ROWS ONLY;