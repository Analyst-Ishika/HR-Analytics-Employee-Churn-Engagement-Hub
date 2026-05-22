# HR Analytics: Employee Churn & Engagement Analysis

## Project Overview
This project targets the challenge of voluntary employee attrition across enterprise operations. Using a dataset of historical workforce transactions, this project replaces speculative assumptions with an engineering-driven data pipeline to identify operational risk variables, map systemic organizational friction, and deliver a data-driven retention roadmap.

## Business Problem
The organization is facing an unquantified increase in voluntary employee departures, creating an operational bottleneck that threatens project continuity and team stability. When a qualified employee leaves, the company incurs immediate unbudgeted costs to market the open position, screen applicants, and run extensive training cycles to get new hires up to speed. During this multi-month transition, the remaining team members face increased workloads, which lowers overall operational output and damages department morale.

The core challenge is that the Human Resources department currently operates entirely reactively. Leadership only uncovers workplace issues, lifestyle stressors, or compensation gaps during exit interviews after an employee has already resigned. This lack of early visibility leaves management unable to identify high-risk teams or address localized organizational friction before it leads to a resignation. To stabilize operations, protect team infrastructure, and reduce recruitment costs, the company needs to move away from speculative assumptions and build a centralized approach to map operational flight risks.

## Tech Stack & Tools
* **Data Engineering & EDA:** Python (Pandas, NumPy, Matplotlib, Seaborn)
* **Database & Staging:** MySQL (Advanced aggregate querying, multi-field joins)
* **Business Intelligence:** Power BI (DAX, Expression-bound conditional formatting, custom combo-charts)

## Project Lifecycle & Technical Approach
1. **Programmatic Data Engineering (Python):** Ingested, cleaned, and typecasted raw employee records; standardized text fields into a uniform taxonomy and binned continuous metrics into discrete categorical cohorts.
2. **Relational Data Warehousing (SQL):** Staged the dataset within a relational database to run cross-sectional, multi-dimensional queries to isolate hidden correlations between workplace lifestyle friction and active churn states.
3. **Executive Intelligence Delivery (Power BI):** Deployed a centralized executive tracking panel utilizing alert-driven logical formatting rules, dual-axis financial benchmarking, and a unified control grid for real-time risk visibility.

## Repository Structure
```text
├── Data/                   # Raw and cleaned dataset files
├── Scripts/                # Python data engineering notebooks and script files
├── SQL/                    # Analytical queries for database validation
├── Dashboard/              # Power BI (.pbix) file and layout templates
└── README.md               # Project documentation
