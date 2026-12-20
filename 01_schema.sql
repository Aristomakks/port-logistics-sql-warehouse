CREATE DATABASE IF NOT EXISTS port_logistics_dw;
USE port_logistics_dw;

CREATE TABLE shipping_lines (
    line_id INT AUTO_INCREMENT PRIMARY KEY,
    line_name VARCHAR(100) NOT NULL UNIQUE,
    country_hq VARCHAR(60) NOT NULL
);

CREATE TABLE vessels (
    vessel_id INT AUTO_INCREMENT PRIMARY KEY,
    vessel_name VARCHAR(100) NOT NULL,
    imo_number VARCHAR(20) NOT NULL UNIQUE,
    line_id INT NOT NULL,
    capacity_teu INT NOT NULL,
    FOREIGN KEY (line_id) REFERENCES shipping_lines(line_id)
);

CREATE TABLE berths (
    berth_id INT AUTO_INCREMENT PRIMARY KEY,
    berth_code VARCHAR(20) NOT NULL UNIQUE,
    terminal_type ENUM('Container', 'Bulk', 'Ro-Ro', 'Oil & Gas') NOT NULL,
    max_draft_meters DECIMAL(4,1) NOT NULL
);

CREATE TABLE importers (
    importer_id INT AUTO_INCREMENT PRIMARY KEY,
    company_name VARCHAR(120) NOT NULL,
    sector ENUM('Retail', 'Energy & Mining', 'Construction', 'Agriculture', 'Telecom') NOT NULL,
    destination_city VARCHAR(60) NOT NULL
);

CREATE TABLE containers (
    container_id INT AUTO_INCREMENT PRIMARY KEY,
    container_number VARCHAR(20) NOT NULL UNIQUE,
    vessel_id INT NOT NULL,
    berth_id INT NOT NULL,
    importer_id INT NOT NULL,
    size_type ENUM('20ft Standard', '40ft Standard', '40ft Reefer') NOT NULL,
    cargo_weight_tons DECIMAL(6,2) NOT NULL,
    arrival_date DATETIME NOT NULL,
    gate_out_date DATETIME NULL,
    base_handling_fee DECIMAL(10,2) NOT NULL,
    demurrage_fee DECIMAL(10,2) DEFAULT 0.00,
    FOREIGN KEY (vessel_id) REFERENCES vessels(vessel_id),
    FOREIGN KEY (berth_id) REFERENCES berths(berth_id),
    FOREIGN KEY (importer_id) REFERENCES importers(importer_id)
);

CREATE TABLE customs_clearances (
    clearance_id INT AUTO_INCREMENT PRIMARY KEY,
    container_id INT NOT NULL UNIQUE,
    inspection_channel ENUM('Green - Auto', 'Yellow - Doc Check', 'Red - Physical Scan') NOT NULL,
    duty_paid DECIMAL(10,2) NOT NULL,
    cleared_at DATETIME NULL,
    FOREIGN KEY (container_id) REFERENCES containers(container_id)
);