# Telecom Churn Analysis Report

## 1. Executive Summary
This analysis is based on a sample dataset of 8 subscriptions belonging to 5 customers, stored across six database tables (customers, subscriptions, complaints, churn, payments, usage_records). The overall churn rate is **50%** (4 of 8 subscriptions, including one that was later reactivated; counting only currently cancelled subscriptions, the rate is 37.5%).

Payment issues are the strongest indicator in this sample: both subscriptions with **failed** payments churned (**100%**), as did half of those with **late** payments (**50%**). Unresolved or pending complaints show the same pattern: all three affected subscriptions churned. By plan tier, **Premium** showed the highest churn at **66.67%** (2 of 3), and Dammam recorded 100% churn, though it represents a single subscription. One of the four churned subscriptions (25%) was reactivated, an early sign that some churn may be recoverable.

Because the dataset is small, all percentages should be read as indicators, not statistically reliable conclusions. The dataset was created for learning purposes.

## 2. Overview (KPIs)
- **Customers:** 5
- **Total Subscriptions:** 8
- **Churn Events:** 4 (1 of them later reactivated)
- **Currently Active Subscriptions:** 5
- **Currently Cancelled Subscriptions:** 3
- **Overall Churn Rate:** 50% (churn records ÷ total subscriptions). If only currently cancelled subscriptions are counted, it is 37.5%.

## 3. Segmentation Analysis
- **By Contract Type:** Monthly and Annual both showed a **50%** churn rate (2 of 4 each).
- **By Plan Tier:** **Premium** had the highest churn rate at **66.67%** (2 of 3), followed by VIP at 50% (1 of 2) and Basic at 33.33% (1 of 3).
- **By City:** Dammam 100% (1 subscription only), Riyadh 50% (2 of 4), Jeddah 33.33% (1 of 3).

## 4. Root Cause Analysis
- **Impact of Payment Status:** Both subscriptions with **Failed** payments churned (**100%**), and 1 of 2 with **Late** payments churned (**50%**). Subscriptions with at least one Paid payment also churned (3 of 7, 42.9%), so payment problems are a strong signal but not the only driver.
- **Customer Complaints:** Of 6 complaints, **3** were resolved and **3** remained unresolved or pending (**50%**). The three unresolved/pending complaints were Network (2) and Billing (1), and all three affected subscriptions churned. This highlights the need for faster resolution of these complaint types.

## 5. Advanced Insights & Recommendations
**Top Churn Reasons:**
- Four different reasons were recorded, each once: `Too_Expensive`, `Bad_Service`, `Moved`, and `Competitor`. No single reason dominates in this sample.
- **Reactivation Rate:** **25%** (1 of 4 churned subscriptions). The returning subscription had left because of `Moved` and came back within a month, which suggests that some churn can be recovered.

**Business Recommendations:**
1. **Automated Payment Alerts:** Notify customers automatically when a payment fails or is late, and offer a simple way to update their payment method or switch to AutoPay.
2. **Priority Complaint Resolution:** Set an SLA to resolve Network and Billing complaints within 24 hours, since all unresolved or pending complaints in this sample were of these types and ended in churn.
3. **Targeted Retention for Premium Users:** Premium showed the highest churn in this sample (2 of 3). Consider loyalty benefits or proactive support, and re-test the finding on a larger dataset.
4. **Win-Back Campaigns:** Test win-back offers, especially for customers who left because of `Too_Expensive` or `Competitor`. The only reactivation so far was linked to `Moved`, so these offers should be treated as a pilot.

## 6. Limitations
- The dataset is small (8 subscriptions, 5 customers), so single cases change percentages significantly.
- Churn rate is calculated from churn records, which include one subscription that was later reactivated.
- The `usage_records` table is part of the database but was not used in the analysis queries or the dashboards; it is available for future analysis linking usage to churn.