# Maven Roasters — Coffee Shop Sales & Operations Analysis (PostgreSQL + Power BI)

## Project Overview
This end-to-end data analytics project explores transaction-level point-of-sale data for **Maven Roasters**, a multi-location coffee shop chain operating across three New York City neighborhoods (**Astoria**, **Hell's Kitchen**, and **Lower Manhattan**). Using **PostgreSQL** for data aggregation and **Power BI** for interactive visualization, this analysis uncovers revenue growth trajectories, peak operating hours, day-of-week demand patterns, and top/bottom product performance to guide staffing and inventory decisions.

---

## 🎯 Business Questions Addressed
1. **Sales Trajectory:** How have Maven Roasters' sales and order volumes trended over time (January – June)?
2. **Weekly Traffic Patterns:** Which days of the week tend to be busiest, and what drives that behavior?
3. **Store Peak Hours:** What times of day are most popular, and does the same trend hold across all three store locations?
4. **Menu & Revenue Drivers:** Which products are sold most and least often, and which items drive the highest total revenue?

---

## Tech Stack & Workflow
* Database & SQL (PostgreSQL): Engineered four modular SQL Views (`vw_months_sales_trends`, `vw_daily_sales`, `vw_hourly_sales`, and `vw_product_performance`) using date/time extraction (`EXTRACT`, `ISODOW`, `TO_CHAR`) and daily/hourly normalization metrics.
* Business Intelligence (Power BI Desktop): Connected directly to PostgreSQL views, configured chronological calendar sorting (`month_number` / `day_number`), applied Top N / Bottom N filtering, and designed a dark-mode executive dashboard.

---

## Key Metrics & Executive Insights

### 1. Overall Performance & Monthly Growth
* Total Revenue: $698,812.33 across 149,116 total orders (Jan – Jun).
* Strong Upward Trajectory: Monthly revenue more than doubled over six months, climbing from $81,677.74 in January to $166,485.88 in June (+103.8% growth), driven by steady expansion in daily transaction volume.

### 2. Busiest Days of the Week
* Consistent All-Week Demand: Daily average order volume remains remarkably steady throughout the week (~**811 to 835 orders/day**), indicating strong habit-driven daily coffee routines rather than weekend-only spikes.
* **Peak Days:** **Friday** leads slightly (**834.7 avg orders/day**), followed closely by **Thursday** (**832.9 avg orders/day**), reflecting end-of-week commuter and office demand.

### 3. Rush Hours Across Store Locations
* Universal Morning Surge (`07:00 – 10:00 AM`): All three locations hit peak customer traffic between 7:00 AM and 10:00 AM (averaging 31–38 orders/hour per store), fueled by morning commuter routines.
* Location Differences:
  * Lower Manhattan (commercial/office district) opens early at `6:00 AM` (`32 avg orders/hr`) and drops off sharply after `5:00 PM` (`5–8 orders/hr`).
  * Astoria and Hell's Kitchen (residential/mixed neighborhoods) maintain steadier afternoon and early evening foot traffic through `7:00–8:00 PM`.

### 4. Product Performance (Revenue vs. Volume)
* Top Revenue Drivers: Large-format beverages dominate the top 10 revenue list—led by Sustainably Grown Organic Lg ($21.2K), Dark Chocolate Lg ($21.0K), and Latte Rg ($19.1K).
* Least Frequently Sold Items: Packaged retail goods—such as Dark Chocolate packaged beans (755 units) and Earl Grey loose-leaf tins (1,271 units)—record the lowest unit sales compared to made-to-order drinks.

---

## 💡 Strategic Recommendations
1. Optimize Shift Scheduling by Store Profile: Front-load barista staffing between 7:00 AM and 10:00 AM across all branches to minimize morning queue times, while shifting afternoon/evening hours from Lower Manhattan toward Astoria and Hell's Kitchen.
2. Promote High-Margin Large Beverages & Upsells: Feature top-performing large drinks (Sustainably Grown Organic Lg, Dark Chocolate Lg) on digital menu boards and train staff to offer size upgrades during the morning rush.
3. Bundle or Rationalize Slow-Moving Packaged SKUs: Pair low-volume packaged beans and tea tins with popular morning beverages as discounted gift/home-brew bundles, or trim underperforming SKUs to reclaim counter space.

---

## Dashboard Preview

### 1. Monthly Sales Trajectory & Overall KPIs
![Monthly Sales Trajectory](sales_trends.png)

### 2. Busiest Days of the Week
![Busiest Days of the Week](busiest_days.png)

### 3. Peak Rush Hours Across Store Locations
![Peak Rush Hours Across Locations](busiest_hours.png)

### 4. Top 10 Revenue-Driving Products
![Top 10 Revenue Products](highest_revenue_items.png)

### 5. Bottom 10 Least Frequently Sold Products
![Bottom 10 Least Sold Products](lowest_revenue_items.png)

---

## 📁 Repository Structure
* `sql_statements.sql` — PostgreSQL schema queries and analytical views answering all four business questions.
* `coffee_shop_sales.pbix` — Multi-page interactive Power BI Desktop report file.
* `sales_trends.png` — Page 1: KPI summary cards and January–June revenue & order growth.
* `busiest_days.png` — Page 2: Daily average order volume across days of the week.
* `busiest_hours.png` — Page 3: Hourly traffic comparison across Astoria, Hell's Kitchen, and Lower Manhattan.
* `highest_revenue_items.png` — Page 4: Top 10 menu items generating the highest total revenue.
* `lowest_revenue_items.png` — Page 5: Bottom 10 slowest-moving products by unit quantity sold.
* `maven_roasters_dashboard.pbix` — Interactive Power BI Desktop report file.
* `dashboard_screenshot.png` — High-resolution export of the Power BI dashboard visuals.
