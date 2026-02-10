# Hotel Booking Analytics – Revenue & Cancellation Risk Analysis

##  Project Overview
This project analyzes hotel booking data to understand the relationship between customer behavior, cancellation patterns, and revenue performance.

The project focuses heavily on **data cleaning**, **feature engineering**, and **business-oriented analysis** using the full data analytics workflow:

Excel → Python → SQL → Power BI

---

##  Business Problem
Hotels face significant revenue loss due to booking cancellations. This project answers key questions:

- Which factors increase the likelihood of cancellations?
- How does lead time affect cancellation behavior?
- Which market segments and countries are high-risk?
- Which hotel type generates more revenue?
- How do booking patterns vary by month?

These insights are critical for revenue management and operational planning.

---

##  Dataset
The dataset contains **119,390 hotel bookings** with 36 columns including:

- Booking information: `lead_time`, `arrival_date_year`, `arrival_date_month`
- Stay details: `stays_in_weekend_nights`, `stays_in_week_nights`
- Customer details: `adults`, `children`, `babies`, `country`
- Segmentation: `market_segment`, `distribution_channel`, `customer_type`
- Financials: `adr`
- Status: `is_canceled`

---

##  Data Cleaning (Python)
This project emphasizes real-world data cleaning challenges:

- Removed irrelevant column: `company`
- Handled missing values in `children`, `country`, and `agent`
- Created new business features:
  - `total_nights`
  - `total_guests`
  - `revenue = adr × total_nights`
- Removed invalid bookings where:
  - `adr = 0`
  - `total_nights = 0`
- Fixed data type issues before exporting to SQL (float → integer)

The cleaned dataset was exported as:


---

##  SQL Analysis
The cleaned data was imported into PostgreSQL using `\copy`.

SQL was used to answer business questions:

- Revenue by hotel type
- Cancellation rate by market segment
- Cancellation risk by lead time groups
- Revenue trends by month
- High-risk countries (filtered using `HAVING COUNT(*) > 200` to avoid small sample bias)

This demonstrates practical CSV-to-database data handling and analytical SQL usage.

---

##  Power BI Dashboard
A professional dashboard was built to visualize:

- Total Revenue
- Cancellation Rate
- Revenue by Hotel Type
- Revenue by Month
- Cancellation Rate by Market Segment
- Cancellation Rate by Lead Time Group
- Cancellation distribution by Country (Map)

Key insight:
> Longer lead times and certain market segments are strongly associated with higher cancellation rates, directly impacting hotel revenue.

---

##  Key Insights
- City hotels generate more revenue than resort hotels
- Bookings with long lead times (90+ days) have significantly higher cancellation rates
- Certain market segments contribute disproportionately to cancellations
- Revenue peaks during summer months
- Filtering low-volume countries prevents misleading cancellation conclusions

---

##  Tools & Technologies
- **Excel** – Initial exploration
- **Python (Pandas)** – Data cleaning and feature engineering
- **PostgreSQL** – Analytical SQL queries
- **Power BI** – Professional dashboard and storytelling
- **GitHub** – Portfolio presentation

---
