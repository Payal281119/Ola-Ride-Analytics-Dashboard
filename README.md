# Ola-Ride-Analytics

# #🚕 OLA Ride Analytics Dashboard

A dynamic, interactive data analytics dashboard built to analyze OLA ride booking operations—focusing on booking trends, cancellations, revenue performance, vehicle efficiency, and customer satisfaction to support data-driven business decisions.

---

## 1️⃣ Short Description 

The OLA Ride Analytics Dashboard is an interactive Power BI report designed to analyze ride bookings between **01 July 2024 – 30 July 2024**.  
It helps stakeholders understand operational performance, cancellation behavior, payment trends, and vehicle-wise revenue insights to improve ride efficiency and profitability.

---

## 2️⃣ Tech Stack

The dashboard was built using the following tools and technologies:

- 📊 **Power BI Desktop** – Data visualization and dashboard development  
- 📂 **Power Query** – Data cleaning and transformation  
- 🧠 **DAX (Data Analysis Expressions)** – KPI calculations and dynamic measures  
- 🗄️ **SQL (MySQL)** – Data cleaning, querying, and business analysis  
- 📑 **Microsoft Excel** – Initial preprocessing and data preparation  
- 📝 **Data Modeling** – Star schema relationships for optimized reporting  
- 📁 **File Formats** – `.pbix`, `.xlsx`, `.sql`, `.png`

---

## 3️⃣ Data Source

**Source:** Simulated OLA Ride Booking Dataset (Analytics Project)

Dataset includes:
- Booking details (date, distance, booking value)
- Ride status (successful / cancelled)
- Cancellation reasons
- Vehicle types (Prime, Mini, Auto, Bike, E-Bike)
- Payment methods
- Customer & driver ratings
- Locations and time slots

Total Bookings Analyzed: **20,407**

---

## 4️⃣ Features / Highlights

### • Business Problem

In a highly competitive ride-hailing market, understanding the factors that impact operational efficiency and customer experience is crucial for business success. Using a Bangalore-based Ola ride dataset, this project analyzes key operational challenges such as ride cancellations, booking inefficiencies, and service gaps. The objective is to uncover actionable insights to improve service reliability, reduce cancellations, and enhance overall customer satisfaction.

Key questions include:
- Why are rides getting cancelled?
- Which vehicles generate the most revenue?
- What payment methods customers prefer?
- Are cancellations linked to customer satisfaction?

---

### • Goal of the Dashboard

To create an interactive analytics solution that:
- Monitor booking and revenue performance
- Identify key factors driving cancellations
- Evaluate vehicle performance and payment trends
- Measure service quality using customer ratings
- Optimize revenue and overall operational efficiency


---

###  • Key Visuals Overview

**Key KPIs**
- Total Bookings: **20,407**
- Total Booking Value: **7M**
- Average Booking Value: **1K**
- Success Rate: **62%**
- Cancellation Rate: **28.1%**

**Vehicle Performance**
- Prime Sedan leads revenue (**1.67M**)
- Strong adoption of E-Bike and Auto rides

**Revenue by Payment Method**
- Cash: **3.8M**
- UPI: **2.8M**
- Cards contribute smaller share

**Cancellation Analysis**
- Driver not moving to pickup (29%)
- Driver personal/vehicle issues (35%)

**Ratings Analysis**
- Average rating ≈ **4.0**
- Service quality stable across vehicles

---

### • Business Impact & Insights

- Strong demand (~20.4K bookings, ~7M revenue) with stable daily volume (640–723 rides/day) → business is consistent and scalable.
- Time-driven demand pattern: Night (6.8K) and Morning (6.1K) dominate, while Evening drops ~50% → demand-supply imbalance risk.
- High cancellation rate (28%) with only ~62% successful rides → major revenue leakage.
- ~70% cancellations are driver/operational driven (personal issues, delays, forced cancellations).
- No strong dependency on location or vehicle type (each ~20% share, locations ~437–445 bookings) → evenly distributed demand.
- Customer experience is stable (ratings ~4.0 across all vehicle types) despite operational inefficiencies.
- High-value customers contribute significantly → opportunity for retention strategies.

  
---

### • Recommendations

- Reduce cancellations: Track driver performance and minimize driver-initiated cancellations
- Optimize supply: Align driver availability with peak demand
- Improve reliability: Enforce vehicle quality and monitor driver behavior
- Smart pricing & vehicles: Promote cost-efficient rides and apply dynamic pricing
- Enhance experience: Optimize demand zones and encourage digital payments



## 5️⃣ Screenshots & Demo

---

### 🔹 Business Overview Dashboard
Shows key KPIs including Total bookings, Total Booking value, Success rate and cancellation rate.

![Business Overview](https://github.com/Payal281119/Ola-Ride-Analytics-Dashboard/blob/main/OLA%20Ride%20Analytics%201.png)


### 🔹 Operational Performance Dashboard
Shows key KPIs including Total bookings, Successful Bookings, Cancelled Bookings and cancellation rate.

![Operational Performance](https://github.com/Payal281119/Ola-Ride-Analytics-Dashboard/blob/main/OLA%20Ride%20Analytics%202.png)
