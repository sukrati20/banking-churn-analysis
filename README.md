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
Age Group =
SWITCH(
    TRUE(),
    'Data'[Age] <= 30, "18-30",
    'Data'[Age] <= 40, "31-40",
    'Data'[Age] <= 50, "41-50",
    'Data'[Age] <= 60, "51-60",
    "61+"
)

Member Status = IF('Data'[IsActiveMember] = 1, "Active", "Inactive")

Dashboard Highlights
![Dashboard Preview](dashboard_screenshot.png.png)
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
├── dashboard_screenshot.png.png        # Screenshot of the finished Power BI dashboard
└── README.md

How to View / Reproduce
Run the SQL scripts in sql/ against the 10,000-row dataset in SQLite to reproduce the baseline aggregations.

Open data/banking_churn.xlsx and inspect the Summary tab to verify Excel formulas against SQL outputs.

Open powerbi/churn_dashboard.pbix in Power BI Desktop to interact with the live slicers and cross-filtered visuals.

### Step 3: Link Your Dashboard Screenshot
1. Rename the dashboard screenshot you already took to **`dashboard_screenshot.png`**.
2. Put that screenshot in the **exact same folder** as your **`README.md`** file.
   *(Because the content above already says `![Dashboard Preview](dashboard_screenshot.png.png)`, GitHub will automatically display your dashboard image inside the README when you upload them together!)*

<ElicitationsGroup message="Let me know once your README.md is saved, or if you need help with the next step:">
  <Elicitation label="It saved as README.md.txt" query="My file saved as README.md.txt instead of README.md—how do I fix it?"/>
  <Elicitation label="Upload project to GitHub" query="I saved my README.md and screenshot! Walk me through uploading the project folder to GitHub step by step."/>
  <Elicitation label="Organize my project folders" query="Help me check how to organize my data, sql, powerbi, and README files into clean folders before submitting."/>
</ElicitationsGroup>
