USE port_logistics_dw;

DELIMITER //

CREATE TRIGGER trg_calculate_demurrage
BEFORE UPDATE ON containers
FOR EACH ROW
BEGIN
    DECLARE total_days INT;
    IF NEW.gate_out_date IS NOT NULL THEN
        SET total_days = DATEDIFF(NEW.gate_out_date, NEW.arrival_date);
        IF total_days > 5 THEN
            SET NEW.demurrage_fee = (total_days - 5) * 120.00;
        ELSE
            SET NEW.demurrage_fee = 0.00;
        END IF;
    END IF;
END //

DELIMITER ;

CREATE OR REPLACE VIEW vw_port_operations_summary AS
SELECT 
    c.container_number,
    sl.line_name AS shipping_line,
    v.vessel_name,
    b.berth_code,
    i.company_name AS importer,
    i.destination_city,
    c.size_type,
    cc.inspection_channel,
    c.arrival_date,
    c.gate_out_date,
    DATEDIFF(COALESCE(c.gate_out_date, '2026-12-14 15:00:00'), c.arrival_date) AS dwell_days,
    c.base_handling_fee,
    c.demurrage_fee,
    (c.base_handling_fee + c.demurrage_fee + cc.duty_paid) AS total_port_and_customs_value
FROM containers c
JOIN vessels v ON c.vessel_id = v.vessel_id
JOIN shipping_lines sl ON v.line_id = sl.line_id
JOIN berths b ON c.berth_id = b.berth_id
JOIN importers i ON c.importer_id = i.importer_id
JOIN customs_clearances cc ON c.container_id = cc.container_id;

DELIMITER //

CREATE PROCEDURE sp_shipping_line_report(IN target_line VARCHAR(100))
BEGIN
    SELECT 
        shipping_line,
        COUNT(container_number) AS total_containers,
        ROUND(AVG(dwell_days), 1) AS avg_dwell_days,
        SUM(base_handling_fee + demurrage_fee) AS port_revenue_usd
    FROM vw_port_operations_summary
    WHERE shipping_line LIKE CONCAT('%', target_line, '%')
    GROUP BY shipping_line;
END //

DELIMITER ;