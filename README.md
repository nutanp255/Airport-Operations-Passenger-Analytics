# Airport Operations & Passenger Analytics

## Project Overview

This project focuses on analyzing airport operations using MySQL. I created a database with flight, passenger, booking, airline, and baggage information.

The simulated dataset is based on Mumbai Airport (BOM) and contains 9 tables with 204 records. I used SQL queries to explore the data and answer 15 practical business questions related to airport operations.

## Business Problem

Airports manage large amounts of operational data. Analyzing this data can help identify operational patterns and areas that may need attention.

This project explores flight operations, departure delays, passenger booking patterns, popular destinations, airline performance, confirmed booking revenue, and baggage operations.

## Project Objectives

- Design a relational database using MySQL.
- Analyze flight and airport operations.
- Calculate booking statistics and revenue.
- Identify popular passenger destinations.
- Compare airline performance and departure delays.
- Analyze passenger and baggage data.
- Apply SQL concepts to practical business requirements and summarize findings.

## Project Documentation

For detailed project information, business requirements, KPI summary, ER diagram, and findings, refer to the case study PDF.

[📄 View Project Documentation (PDF)](https://github.com/nutanp255/Airport-Operations-Passenger-Analytics/blob/main/Airport%20Operations%20%26%20Passenger%20Analytics.pdf)

## Tools & Technologies

| Tool / Technology | Purpose |
|---|---|
| MySQL 8.0 | Database management |
| MySQL Workbench | Writing and executing SQL queries |
| SQL | Data analysis |
| Microsoft Word | Project documentation |
| GitHub | Project storage and presentation |

## Database Information

| Details | Information |
|---|---|
| Database Name | `airport_analytics` |
| Database Type | Relational |
| MySQL Version | 8.0 |
| Airport | Mumbai Airport (BOM) |
| Total Tables | 9 |
| Total Records | 204 |

The simulated dataset contains the following tables:

| Table Name | Records |
|---|---:|
| airports | 8 |
| airlines | 4 |
| aircraft | 6 |
| terminals | 2 |
| gates | 8 |
| passengers | 30 |
| flights | 30 |
| bookings | 60 |
| baggage | 56 |
| **Total** | **204** |

**SQL Dataset**

The SQL setup file contains the database and table creation statements along with the sample records.

[📂 View SQL Dataset](https://github.com/nutanp255/Airport-Operations-Passenger-Analytics/blob/main/airport_analytics.sql)

## Key Performance Indicators (KPIs)

| KPI | Value |
|---|---:|
| Total Flights | 30 |
| Total Airlines | 4 |
| Total Passengers | 30 |
| Total Bookings | 60 |
| Confirmed Bookings | 57 |
| Cancelled Flights | 3 |
| Average Departure Delay | 17.59 minutes |
| Total Confirmed Booking Revenue | INR 4,99,400.00 |

### KPI Dashboard

The dashboard below presents visual summaries of airport operations and passenger analytics.

[🖼️ View KPI Dashboard](images/airport-operations-kpi-dashboard.png)

## Entity Relationship Diagram (ER Diagram)

The ER diagram shows the nine database tables and their primary-key and foreign-key relationships.

[🖼️ View Entity Relationship Diagram](images/airport-analytics-erd.png)

## Business Requirements & SQL Analysis

The project covers 15 business questions across the following areas:

- Flight details, status, and scheduled departure time analysis.
- Route-based flight identification and popular destination analysis.
- Airline-wise flight counts and airline performance comparison.
- Booking fare, booking status, and travel-class analysis.
- Departure delay calculation and route-wise delay analysis.
- Gate assignment and baggage volume analysis.
- Airline ranking based on average ticket fare.

## Key Findings

- Economy class recorded 45 bookings, compared with 15 in Business class.
- Vistara recorded the highest average ticket fare at INR 11,357.14.
- The baggage analysis returned records for 27 flights.
- All 8 gates had at least one flight assignment.
- The dataset contains 30 flights operated by 4 airlines.

## SQL Concepts Used

- SELECT, WHERE, ORDER BY and LIMIT
- GROUP BY and HAVING
- INNER JOIN and LEFT JOIN
- Aggregate Functions (COUNT, SUM, AVG, MAX)
- Subqueries
- Common Table Expressions (CTEs)
- Window Functions
- DENSE_RANK()
- TIMESTAMPDIFF()
- NULL Value Handling

## How to Run the Project

1. Install MySQL 8.0 and MySQL Workbench.
2. Download or clone this GitHub repository.
3. Open the SQL setup script in MySQL Workbench.
4. Execute the script to create the database and tables.
5. Run the 15 business queries and review the outputs.

## Future Scope

- Create an interactive dashboard using Power BI or Tableau.
- Analyze flight delays and passenger trends over a longer period.
- Integrate real-time airport operational data.
- Use Python for further analysis and visualization.

---

## Connect With Me

🐙 [GitHub Profile](https://github.com/nutanp255)

💼 [LinkedIn Profile](https://www.linkedin.com/in/nutan-padekar/)
