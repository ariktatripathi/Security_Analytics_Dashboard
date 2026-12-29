# Security Analytics: Network Intrusion Detection Dashboard

An interactive end-to-end cybersecurity analytics dashboard built with **MySQL** and **Power BI** to analyze network traffic logs, detect malicious activity, and triage high-volume anomalies.

![Dashboard Preview](Security_Analytics.png)

## Project Overview
Modern Security Operations Centers (SOC) deal with massive volumes of network logs daily. This project simulates a security data pipeline by ingesting **175,341** network flow records from the **UNSW-NB15** dataset into a relational MySQL database, engineering SQL views for threat aggregation, and visualizing key intrusion metrics in a dark-themed Power BI dashboard.

## Key Metrics (Snapshot)
* **Total Events Analyzed:** 175,341
* **Detected Attacks:** 119,341 (**68.06%** Attack Rate)
* **Average Source Bytes:** 8.84K
* **Top Attack Categories:** Generic, Exploits, Fuzzers, DoS, Reconnaissance
* **Most Targeted Protocols:** UDP (41.36%), TCP (34.21%), UNAS (10.13%)

## Tech Stack
* **Database:** MySQL (Data ingestion via `LOAD DATA LOCAL INFILE`, schema design, analytical views)
* **BI & Visualization:** Microsoft Power BI Desktop (Live MySQL Connector/NET, DAX measures, interactive cross-filtering)
* **Dataset:** [UNSW-NB15 Network Intrusion Dataset](https://research.unsw.edu.au/projects/unsw-nb15-dataset)

## Repository Structure
* `Security_Analytics.pbix` — Complete Power BI dashboard file (data cached inside for immediate viewing)
* `Security_analytics.pdf` — Static PDF export of the final dashboard for quick viewing in the browser
* `Security_Analytics.png` — High-resolution screenshot of the dashboard
* `security_logs.sql` — SQL scripts used to create the schema and analytical views (`vw_attack_summary`, `vw_protocol_threats`, `vw_high_volume_anomalies`)

## Dashboard Features
* **KPI Summary Row:** Tracks total network events, detected attacks, average source bytes, and overall attack rate % using custom DAX measures.
* **Threat Distribution Charts:** Visualizes attack frequency by category and identifies the most heavily targeted network services (`dns`, `http`, `smtp`, etc.).
* **Protocol Breakdown:** Donut chart highlighting malicious traffic distribution across network protocols.
* **Top 10 Alert Triage Table:** Surfaces the top 10 highest-volume attack events sorted by source bytes (`sbytes`) to help analysts prioritize potential DoS or data exfiltration incidents without scrolling through raw logs.
* **Interactive Slicers:** Filter the entire dashboard dynamically by **Protocol** (`proto`) and **Attack Category** (`attack_cat`).

## How to Run Locally
1. Load the UNSW-NB15 CSV file into a local MySQL database named `security_analytics` (table: `network_logs`).
2. Run `security_logs.sql` in MySQL Workbench to generate the schema and summary views.
3. Open `Security_Analytics.pbix` in Power BI Desktop (you can view and interact with the cached data immediately without setting up MySQL, or install **MySQL Connector/NET** to refresh from your local database).
