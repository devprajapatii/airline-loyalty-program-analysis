# ✈️ Airline Loyalty Program Analysis

## 📌 Project Overview

This project analyzes customer behavior, loyalty program performance, flight activity, and rewards engagement using **SQL** and **Power BI**.

The objective is to transform raw airline customer data into actionable business insights that support customer retention, loyalty program optimization, and data-driven decision-making.

---

## 🎯 Business Problem

Airline loyalty programs generate valuable customer data, but organizations often struggle to understand:

* Which customer segments are most valuable
* How loyalty cards perform
* Travel behavior patterns
* Customer retention levels
* Rewards redemption effectiveness

This project addresses these challenges through data analysis and interactive dashboards.

---

## 🛠 Tools & Technologies

* SQL
* Power BI
* DAX
* CSV Datasets
* GitHub

---

## 📂 Dataset Information

### Customer Loyalty History

Contains customer profile and membership details:

* Loyalty Number
* Country
* Province
* City
* Postal Code
* Gender
* Education
* Salary
* Marital Status
* Loyalty Card
* CLV
* Enrollment Type
* Enrollment Year
* Enrollment Month
* Cancellation Year
* Cancellation Month


### Customer Flight Activity

Contains customer travel and rewards information:

* Loyalty Number
* Year
* Month
* Total Flights
* Distance
* Points Accumulated
* Points Redeemed
* Dollar Cost Points Redeemed

---

## 📊 Dashboard Pages

### 1. Executive Summary

Provides a high-level overview of loyalty program performance.

**KPIs:**

* Total Members
* Active Members
* Cancelled Members
* Average CLV
* Membership Growth

**Dashboard Preview**

![Executive Summary](Dashboard%20Images/executive_summary.png)

---

### 2. Customer Profile Analysis

Analyzes customer demographics and membership distribution.

**Insights Covered:**

* Education Distribution
* Gender Distribution
* Marital Status Analysis
* Province-wise Members
* Average Salary Analysis

**Dashboard Preview**

![Customer Profile](Dashboard%20Images/customer_profile.png)

---

### 3. Flight Activity Analysis

Examines customer travel behavior and flight trends.

**Insights Covered:**

* Total Flights
* Total Distance Traveled
* Average Flights per Member
* Monthly Flight Trends
* Loyalty Card Performance

**Dashboard Preview**

![Flight Activity](Dashboard%20Images/flight_activity.png)

---

### 4. Points Analysis

Analyzes rewards accumulation and redemption behavior.

**Insights Covered:**

* Total Points Accumulated
* Total Points Redeemed
* Points Balance
* Province-wise Redemption
* Year-over-Year Comparison

**Dashboard Preview**

![Points Analysis](Dashboard%20Images/points_analysis.png)

---

## 🔍 SQL Analysis

SQL was used for:

* Data Exploration
* KPI Calculations
* Aggregations
* Customer Segmentation
* Membership Analysis
* Business Insight Generation

SQL queries are available in:

```text
SQL/Airline_Loyalty_Program_SQL_Queries.sql
```

---

## 📈 Key Insights

### Customer Insights

* Bachelor degree holders represent the largest customer segment.
* Gender distribution is nearly balanced.
* Married customers account for the majority of members.
* Ontario contributes the highest number of loyalty program members.

### Membership Insights

* Star Loyalty Card has the largest membership base.
* Active members account for approximately 87% of all members.
* Membership enrollment shows positive growth over time.

### Flight Activity Insights

* July is the busiest travel month.
* Members collectively traveled hundreds of millions of miles.
* Travel activity peaks during the summer season.

### Rewards Program Insights

* Points accumulation continues to grow year-over-year.
* Reward redemption remains relatively low.
* Opportunities exist to improve rewards utilization.

---

## 💡 Business Recommendations

### Improve Reward Redemption

Introduce:

* Limited-time reward campaigns
* Bonus redemption offers
* Personalized reward suggestions

### Increase Customer Retention

Target less-active members through personalized engagement programs.

### Promote High-Performing Loyalty Cards

Expand marketing efforts around the Star Loyalty Card due to its strong customer adoption.

### Regional Growth Strategy

Focus acquisition efforts in high-performing provinces while creating tailored campaigns for underperforming regions.

### Seasonal Planning

Use travel trend insights to optimize operations during peak travel periods.

---

## 📁 Project Structure

```text
Airline-Loyalty-Program-Analysis
│
├── Dataset
│   ├── Customer Loyalty History.csv
│   └── Customer Flight Activity.csv
│
├── SQL
│   └── Airline_Loyalty_Program_SQL_Queries.sql
│
├── Dashboard Images
│   ├── executive_summary.png
│   ├── customer_profile.png
│   ├── flight_activity.png
│   └── points_analysis.png
│
├── PowerBI
│   └── Airline_Loyalty_Program.pbix
│
├── Reports
│   └── Project_Report.pdf
│
└── README.md
```

---

## 🚀 Project Outcome

This project demonstrates the complete analytics workflow:

* Data Preparation
* SQL Analysis
* KPI Development
* Data Visualization
* Business Insight Generation
* Dashboard Design

The solution helps stakeholders understand customer behavior, monitor loyalty program performance, and make informed business decisions.

---

## 👨‍💻 Author

**Dev Prajapati**

B.E. Information Technology Student
|Aspiring Data Analyst | SQL | Power BI | Data Analytics

---

⭐ If you found this project useful, consider giving it a star.
