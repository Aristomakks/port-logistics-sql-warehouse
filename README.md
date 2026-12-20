# 🚢 Port & Maritime Logistics Data Warehouse (`port_logistics_dw`)

An end-to-end **MySQL 8.0** relational data warehouse and automated analytics suite modeled after container terminal operations at a major Atlantic maritime hub (Pointe-Noire, Republic of the Congo).

## 🎯 Business Problem
Port authorities and terminal operators lose millions annually to berth congestion, delayed customs clearances, and manual demurrage fee tracking. This project solves those operational blind spots by:
1. Centralizing vessel, berth, container, importer, and customs inspection records into a **normalized 6-table relational schema**.
2. Automating storage penalty calculations using a **MySQL `BEFORE UPDATE` Trigger** (`$120/day` after a 5-day free window).
3. Providing real-time executive reporting through reusable **SQL Views** and parameterized **Stored Procedures**.

---

## 🗂️ Repository Structure
* **`01_schema.sql`** — Builds the `port_logistics_dw` database with 6 normalized tables, `ENUM` domain constraints, and Primary/Foreign Key integrity (`shipping_lines`, `vessels`, `berths`, `importers`, `containers`, `customs_clearances`).
* **`02_seed_data.sql`** — Populates Q4 operational data across 5 international shipping lines, 5 container vessels, 5 deep-water berths, 6 regional importers, and 14 container shipments.
* **`03_automation.sql`** — Implements:
  * `trg_calculate_demurrage` (`TRIGGER`): Automatically calculates demurrage charges upon container `gate_out_date` entry.
  * `vw_port_operations_summary` (`VIEW`): Joins all 6 tables into a unified operational reporting layer with live dwell-time calculations.
  * `sp_shipping_line_report` (`STORED PROCEDURE`): Generates on-demand container volume, average dwell time, and revenue metrics for any shipping line.
* **`04_business_analysis.sql`** — Executes live automation verification and 4 executive KPI queries analyzing customs bottlenecks, regional corridor revenue, berth tonnage, and top corporate importers.

---

## 📊 Key Analytical Findings (From Q4 Sample Dataset)
* **Top Corporate Importers:** **Kouilou Energy Services** (`$2,710.00` billed across 3 containers) and **Brazza BTP Construction** (`$2,220.00` across 2 containers) represent the highest direct port revenue accounts.
* **Customs Bottlenecks & Demurrage:** Shipments routed through **`Red - Physical Scan`** experience significantly longer port dwell times (8–13 days) compared to **`Green - Auto`** clearances (2–3 days), generating the majority of port demurrage penalties.
* **Corridor Demand:** **Pointe-Noire** and **Brazzaville** drive the highest combined port handling and customs duty volume across Energy, Retail, and Construction sectors.

---
## 🗺️ Database Architecture (ER Diagram)
![Port Logistics ER Diagram](er_diagram.png)

## 📈 Visual Dashboard
![Port and Customs Value by Importer](chart_importer_revenue.png)

markdown
![Power BI Executive Dashboard](powerbi_dashboard.png)

## 🛠️ Tech Stack & SQL Concepts Demonstrated
* **Database Engine:** MySQL 8.0 / MySQL Workbench
* **Data Modeling:** Star-schema warehouse design, 3NF normalization, Primary/Foreign Keys, `ENUM` & `UNIQUE` constraints
* **Automation:** `TRIGGERS`, `VIEWS`, `STORED PROCEDURES` (`DELIMITER`, `IN` parameters)
* **Analytics:** Multi-table `INNER` & `LEFT JOIN`s, `DATEDIFF()`, `COALESCE()`, `GROUP BY`, `HAVING`, and aggregate KPIs (`SUM`, `COUNT`, `AVG`, `ROUND`)