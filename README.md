# Telecom Customer Churn Analysis

## 📌 Project Overview
This project provides an in-depth analysis of customer churn for a telecom company. Using SQL, the project explores subscriptions, payment history, and complaint records to identify the key drivers of churn and provide actionable business recommendations. The results are presented in two interactive dashboards: Power BI and Excel.

> **Data note:** The dataset is a small sample created for learning purposes (8 subscriptions belonging to 5 customers), so all percentages should be read as indicators, not statistically reliable conclusions.

## 📂 Repository Structure
- `schema/`: SQL scripts for creating tables (`create_tables.sql`) and inserting sample data (`insert_data.sql`).
- `analysis/`: The main SQL queries (`churn_analysis.sql`) used to extract insights.
- `reports/`: The business report (`churn_report.md`), the Power BI dashboard (`telecom_churn_dashboard.pbix`), the Excel dashboard (`telecom_churn_dashboard.xlsx`), the dashboard preview images (`powerbi_dashboard.png`, `excel_dashboard.png`), and the ERD (`ERD.png`).

## 🛠️ Tech Stack
- **Database:** MySQL
- **Language:** SQL (DDL for schema creation, DML for data insertion, DQL for analysis)
- **Visualization:** Power BI (Interactive Dashboard) and Excel (Pivot Tables, Pivot Charts, and Slicers)
- **Tools:** Sublime Text (writing SQL scripts), MySQL Command Line Client (executing the scripts), Lucidchart (ERD diagram).

## 🗄️ Database Schema
The database consists of 6 relational tables:
1. **Customers:** Demographics and signup details.
2. **Subscriptions:** Contract types, plan tiers, and status.
3. **Usage_Records:** Daily usage behavior (data, calls, SMS). Included in the database for completeness; not used in the analysis queries or dashboards.
4. **Payments:** Payment history (Paid, Late, Failed).
5. **Complaints:** Customer complaints and resolution status.
6. **Churn:** Records of churned subscriptions, their reasons, and reactivation dates.

### Entity-Relationship Diagram (ERD)
![Database ERD](reports/ERD.png)
*(Note: I designed this ERD using Lucidchart and translated it into SQL DDL scripts).*

## 💡 Key Insights
## 💡 Key Insights
Churn rate is calculated as churn records ÷ total subscriptions (4 of 8), which includes one subscription that was later reactivated; counting only currently cancelled subscriptions, it is 37.5%.
- **Overall Churn Rate:** 50% (4 of 8 subscriptions).
- **Payment Issues:** Both subscriptions with Failed payments churned (100%), and 1 of 2 with Late payments churned (50%).
- **Complaints:** 3 of 6 complaints remain unresolved or pending (50%), and all three affected subscriptions churned.
- **Plan Tier:** Premium has the highest churn rate (66.67%, 2 of 3 subscriptions).
- **Reactivation:** 1 of 4 churned subscriptions (25%) was reactivated.

## 🚀 How to Run the Project
1. Clone this repository.
2. Run `schema/create_tables.sql` in MySQL to set up the database.
3. Run `schema/insert_data.sql` to populate the data.
4. Execute the queries in `analysis/churn_analysis.sql` to view the insights.

## 📸 Dashboard Preview
### 1. Power BI Dashboard
![Power BI Dashboard](reports/powerbi_dashboard.png)

### 2. Excel Dashboard
![Excel_dashboard](reports/excel_dashboard.png)

## 👩‍💻 Author
**Aisha** — Data Analyst Portfolio

[LinkedIn](https://linkedin.com/in/aisha-s-alghamdi)