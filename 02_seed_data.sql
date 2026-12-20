USE port_logistics_dw;

INSERT INTO shipping_lines (line_name, country_hq) VALUES
    ('CMA CGM', 'France'),
    ('Maersk Line', 'Denmark'),
    ('MSC (Mediterranean Shipping)', 'Switzerland'),
    ('Hapag-Lloyd', 'Germany'),
    ('Bolloré Africa Logistics', 'France');
    
    INSERT INTO vessels (vessel_name, imo_number, line_id, capacity_teu) VALUES
    ('CMA CGM Pointe-Noire', 'IMO9451021', 1, 8500),
    ('Maersk Congo', 'IMO9632184', 2, 11000),
    ('MSC Loango', 'IMO9710452', 3, 9400),
    ('Hapag Kouilou', 'IMO9528910', 4, 6800),
    ('CMA CGM Brazzaville', 'IMO9812305', 1, 10200);
    
    INSERT INTO berths (berth_code, terminal_type, max_draft_meters) VALUES
    ('QUAI-G1', 'Container', 16.0),
    ('QUAI-G2', 'Container', 15.5),
    ('QUAI-D1', 'Bulk', 13.0),
    ('QUAI-R1', 'Ro-Ro', 12.5),
    ('QUAI-O1', 'Oil & Gas', 17.5);
    
    INSERT INTO importers (company_name, sector, destination_city) VALUES
    ('Congo Retail Group', 'Retail', 'Pointe-Noire'),
    ('Kouilou Energy Services', 'Energy & Mining', 'Pointe-Noire'),
    ('Brazza BTP Construction', 'Construction', 'Brazzaville'),
    ('Niari Agro-Import', 'Agriculture', 'Dolisie'),
    ('Atlantique Telecom SA', 'Telecom', 'Brazzaville'),
    ('Mayombe Timber & Hardware', 'Construction', 'Pointe-Noire');
    
    INSERT INTO containers (container_number, vessel_id, berth_id, importer_id, size_type, cargo_weight_tons, arrival_date, gate_out_date, base_handling_fee, demurrage_fee) VALUES
    ('CMAU4829101', 1, 1, 1, '40ft Standard', 24.50, '2026-10-02 08:15:00', '2026-10-05 14:30:00', 450.00, 0.00),
    ('CMAU4829102', 1, 1, 2, '40ft Reefer', 21.80, '2026-10-02 08:45:00', '2026-10-12 16:00:00', 620.00, 540.00),
    ('MSKU9102834', 2, 1, 3, '40ft Standard', 26.10, '2026-10-08 11:00:00', '2026-10-18 10:15:00', 450.00, 600.00),
    ('MSKU9102835', 2, 1, 4, '20ft Standard', 14.20, '2026-10-08 11:20:00', '2026-10-10 09:45:00', 280.00, 0.00),
    ('MSCU7734120', 3, 2, 5, '20ft Standard', 12.90, '2026-10-15 06:30:00', '2026-10-22 15:10:00', 280.00, 240.00),
    ('MSCU7734121', 3, 2, 1, '40ft Reefer', 22.40, '2026-10-15 07:00:00', '2026-10-17 11:30:00', 620.00, 0.00),
    ('HLCU3398120', 4, 2, 6, '40ft Standard', 27.00, '2026-11-01 13:10:00', '2026-11-14 17:00:00', 450.00, 960.00),
    ('HLCU3398121', 4, 2, 2, '40ft Standard', 25.30, '2026-11-01 13:40:00', '2026-11-04 10:00:00', 450.00, 0.00),
    ('CMAU5501928', 5, 1, 3, '40ft Standard', 26.80, '2026-11-10 09:00:00', '2026-11-21 14:20:00', 450.00, 720.00),
    ('CMAU5501929', 5, 1, 4, '40ft Reefer', 20.50, '2026-11-10 09:30:00', '2026-11-13 16:45:00', 620.00, 0.00),
    ('MSKU9188271', 2, 1, 5, '20ft Standard', 13.75, '2026-11-19 14:00:00', '2026-11-27 11:00:00', 280.00, 360.00),
    ('MSCU7790144', 3, 2, 1, '40ft Standard', 23.90, '2026-12-01 07:45:00', '2026-12-03 15:20:00', 450.00, 0.00),
    ('CMAU5590112', 1, 1, 2, '40ft Reefer', 22.10, '2026-12-05 10:15:00', NULL, 620.00, 480.00),
    ('HLCU3399450', 4, 2, 6, '20ft Standard', 15.60, '2026-12-08 16:00:00', NULL, 280.00, 120.00);
    
    INSERT INTO customs_clearances (container_id, inspection_channel, duty_paid, cleared_at) VALUES
    (1, 'Green - Auto', 1200.00, '2026-10-04 10:00:00'),
    (2, 'Red - Physical Scan', 3400.00, '2026-10-11 14:30:00'),
    (3, 'Red - Physical Scan', 2900.00, '2026-10-17 12:00:00'),
    (4, 'Green - Auto', 850.00, '2026-10-09 15:20:00'),
    (5, 'Yellow - Doc Check', 1450.00, '2026-10-21 11:45:00'),
    (6, 'Green - Auto', 2100.00, '2026-10-16 16:10:00'),
    (7, 'Red - Physical Scan', 3150.00, '2026-11-13 15:00:00'),
    (8, 'Green - Auto', 1900.00, '2026-11-03 14:15:00'),
    (9, 'Red - Physical Scan', 2750.00, '2026-11-20 13:30:00'),
    (10, 'Green - Auto', 1650.00, '2026-11-12 17:00:00'),
    (11, 'Yellow - Doc Check', 1300.00, '2026-11-26 10:30:00'),
    (12, 'Green - Auto', 1750.00, '2026-12-02 18:00:00'),
    (13, 'Red - Physical Scan', 3600.00, NULL),
    (14, 'Yellow - Doc Check', 1100.00, NULL);