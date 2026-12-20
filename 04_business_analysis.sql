USE port_logistics_dw;

-- ==========================================================
-- PART A: TEST YOUR AUTOMATION (TRIGGER, VIEW & PROCEDURE)
-- ==========================================================

-- 1. Live Trigger Test: Gate out container CMAU5590112 (arrived Dec 5 -> released Dec 14 = 9 days)
-- Since 9 days > 5 free days (4 extra days x $120), demurrage_fee automatically updates to $480.00!
UPDATE containers 
SET gate_out_date = '2026-12-14 15:00:00' 
WHERE container_number = 'CMAU5590112';

-- 2. Query your automated Executive View
SELECT * FROM vw_port_operations_summary 
ORDER BY arrival_date DESC;

-- 3. Call your Stored Procedure for CMA CGM
CALL sp_shipping_line_report('CMA CGM');


-- ==========================================================
-- PART B: PORTFOLIO CASE STUDY QUERIES (BUSINESS INSIGHTS)
-- ==========================================================

-- Q1. Customs Bottleneck Analysis: Do Red-channel physical scans cause longer port delays?
SELECT 
    inspection_channel,
    COUNT(container_number) AS total_containers,
    ROUND(AVG(dwell_days), 1) AS avg_dwell_days,
    SUM(demurrage_fee) AS total_demurrage_generated_usd
FROM vw_port_operations_summary
GROUP BY inspection_channel
ORDER BY avg_dwell_days DESC;

-- Q2. Regional Corridor Demand: Which destination cities generate the highest port & customs revenue?
SELECT 
    destination_city,
    COUNT(container_number) AS shipments,
    SUM(base_handling_fee + demurrage_fee) AS direct_port_revenue_usd,
    SUM(total_port_and_customs_value) AS total_economic_value_usd
FROM vw_port_operations_summary
GROUP BY destination_city
ORDER BY total_economic_value_usd DESC;

-- Q3. Berth Utilization & Congestion: Which terminal quay handles the heaviest cargo volume?
SELECT 
    b.berth_code,
    b.terminal_type,
    COUNT(c.container_id) AS containers_handled,
    SUM(c.cargo_weight_tons) AS total_tonnage,
    ROUND(AVG(DATEDIFF(COALESCE(c.gate_out_date, '2026-12-14 15:00:00'), c.arrival_date)), 1) AS avg_berth_dwell_days
FROM berths b
LEFT JOIN containers c ON b.berth_id = c.berth_id
GROUP BY b.berth_id, b.berth_code, b.terminal_type
ORDER BY total_tonnage DESC;

-- Q4. Top Corporate Importers Leaderboard (Ranking customers by total port fees paid)
SELECT 
    importer,
    COUNT(container_number) AS total_containers,
    SUM(base_handling_fee) AS handling_fees_usd,
    SUM(demurrage_fee) AS penalty_fees_usd,
    SUM(base_handling_fee + demurrage_fee) AS total_port_billed_usd
FROM vw_port_operations_summary
GROUP BY importer
ORDER BY total_port_billed_usd DESC;