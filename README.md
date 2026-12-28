# Banking Customer Churn & Deposit Risk Analysis

An end-to-end data analysis project evaluating customer attrition and deposit exposure across **10,000 retail banking customers** in **France, Spain, and Germany**. Built using **SQLite**, **Microsoft Excel**, and **Power BI** to identify high-risk segments and recommend actionable retention strategies.

---

## Project Overview

Customer churn doesn't just reduce headcount—it directly threatens a bank's deposit base. This project answers three core business questions:
1. **Where is churn concentrated?** (Geography, Age Group, Active Status)
2. **How much deposit balance is at risk?** (Quantifying financial exposure from exited customers)
3. **Which segments should retention teams prioritize first?** (Balancing churn rate with balance exposure)

---

## Tools & Workflow

| Stage | Tool | What Was Done |
| :--- | :--- | :--- |
| **1. Data Storage & Querying** | **SQLite** | Loaded 10,000 raw customer records; ran exploratory and segmentation scripts (`00`, `01`, etc.) to validate row counts, check nulls, and aggregate baseline churn metrics. |
| **2. Validation & Reconciliation** | **Microsoft Excel** | Built a `Summary` tab using `COUNTIF`, `COUNTIFS`, and `SUMIFS` formulas across Country, Active Status, and Age Groups (`18-30` to `61+`) to cross-check and verify all SQL outputs. |
| **3. Dashboard & Storytelling** | **Power BI Desktop** | Created a reusable DAX measure layer (`Total Customers`, `Churned Customers`, `Churn Rate`, `Deposits at Risk`), calculated columns (`Age Group`, `Member Status`), interactive slicers (`Geography`, `Gender`, `Member Status`), and an executive-ready report layout. |

---

## Key Metrics & DAX Measures

The Power BI data model computes all KPIs dynamically from the raw 10,000-row `Data` table:

```dax
Total Customers = COUNTROWS('Data')

Churned Customers = CALCULATE(COUNTROWS('Data'), 'Data'[Exited] = 1)

Churn Rate = DIVIDE([Churned Customers], [Total Customers], 0)

Deposits at Risk = CALCULATE(SUM('Data'[Balance]), 'Data'[Exited] = 1)

Calculated columns for segmentation:
Dashboard Highlights
Executive KPI Strip: Total Customers (10,000), Churned Customers, Overall Churn Rate (20.4%), and Total Deposits at Risk.

Deposits at Risk & Churn Rate by Country: Combo chart highlighting Germany as the primary risk driver in both churn percentage and deposit exposure compared to France and Spain.

Churn Rate by Age Group: Column chart showing a sharp increase in attrition across middle-aged brackets (41–50 and 51–60).

Active vs. Inactive Members: Side-by-side comparison showing that Inactive members churn at a significantly higher rate than Active members.

Interactive Slicers: Filter the entire report dynamically by Geography, Gender, and Member Status.

Key Findings & Recommendations
Prioritize Germany for Retention Outreach: Germany drives the highest churn rate and deposit exposure. Focus targeted fee waivers, loyalty perks, and relationship-manager check-ins on high-balance German accounts to protect the largest pool of deposits at risk.

Re-engage Inactive Members Early: Inactive customers churn at nearly double the rate of active customers. Build automated nudges (app engagement reminders, personalized product offers) before inactive customers drift into full attrition.

Tailor Offers for Ages 41–60: Middle-aged cohorts show a sharp spike in attrition. Introduce mid-career financial planning, bundled banking benefits, and high-yield savings incentives designed for this segment.

Project Structure
├── data/
│   └── banking_churn.xlsx          # Raw Data tab + verified Excel Summary tab
├── sql/
│   ├── 00_setup_and_checks.sql     # Row count validation & null checks
│   └── 01_churn_analysis.sql       # Country, status, and age group aggregations
├── powerbi/
│   └── churn_dashboard.pbix        # Interactive Power BI dashboard
├── dashboard_screenshot.png        # Screenshot of the finished Power BI dashboard
└── README.md

How to View / Reproduce
Run the SQL scripts in sql/ against the 10,000-row dataset in SQLite to reproduce the baseline aggregations.

Open data/banking_churn.xlsx and inspect the Summary tab to verify Excel formulas against SQL outputs.

Open powerbi/churn_dashboard.pbix in Power BI Desktop to interact with the live slicers and cross-filtered visuals.
4. Scroll down to `## Dashboard Highlights`—now you'll see `![Dashboard Preview](dashboard_screenshot.png)`. If your screenshot file has a different name, swap `dashboard_screenshot.png` inside the parentheses `()` for your exact filename or copied image link.
5. Click the **Preview** tab at the top left of the editor to make sure both the text and image appear, then click the green **Commit changes...** button in the top right to save it.
