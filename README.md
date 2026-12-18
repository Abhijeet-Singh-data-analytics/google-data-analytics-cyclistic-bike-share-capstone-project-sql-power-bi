# 🚴 Cyclistic Bike-Share Analysis Capstone Project

> **Google Data Analytics Capstone Project:** An end-to-end analysis of Cyclistic bike-share trip data to understand how **annual members and casual riders use the service differently** and identify data-driven opportunities to increase casual-to-member conversion.

[![SQL](https://img.shields.io/badge/SQL-PostgreSQL-4169E1?logo=postgresql&logoColor=white)](https://www.postgresql.org/)
[![BI](https://img.shields.io/badge/BI-Power%20BI-F2C811?logo=powerbi&logoColor=black)](https://powerbi.microsoft.com/)
[![Data](https://img.shields.io/badge/Data-CSV-217346?logo=file)](https://divvybikes.com/data-license-agreement)
[![Project](https://img.shields.io/badge/Project-Google%20Data%20Analytics-4285F4?logo=google&logoColor=white)](https://www.coursera.org/professional-certificates/google-data-analytics)

> **Primary objective:** Turn 12 months of raw trip records into a cleaned analytical dataset, behavioral insights, an interactive Power BI dashboard, and actionable membership-growth recommendations.

---

<a name="project-timeline"></a>
## 📅 Project Work & Repository Timeline

- **Project Execution & Completion:** December 2025 – January 2026
- **Work Completed:** Consolidated 12 monthly CSV datasets in PostgreSQL; performed data profiling, validation, SQL-based cleaning, transformation and feature engineering. Prepared 3,696,496 cleaned records and developed an interactive Power BI dashboard with KPI measures and visualizations.
- **GitHub Publication:** September – October 2026. Organized and uploaded completed SQL scripts, supporting project files and documentation to the repository.

> **Note:** The analysis covers December 2024 – November 2025. These dates represent the historical data period, not the project execution period.

---


## 🧭 Quick Navigation

[Overview](#overview) · [Problem Statement](#problem-statement) · [Dataset](#dataset) · [Tools](#tools-technologies) · [Methodology](#methodology) · [Dashboard](#dashboard-output) · [Key Insights](#key-insights) · [Recommendations](#business-recommendations) · [How to Run](#how-to-run) · [Repository Structure](#repository-structure) · [Future Work](#future-work)

---

## 📌 Project at a Glance

| Area | Details |
|---|---|
| **Project Type** | Google Data Analytics Capstone Project |
| **Business Domain** | Bike Sharing / Mobility |
| **Analysis Period** | December 2024 – November 2025 |
| **Raw Data Volume** | **5,590,832 rows × 13 columns** |
| **Final Clean Dataset** | **3,696,496 rows** |
| **Primary SQL Platform** | PostgreSQL |
| **Visualization Platform** | Microsoft Power BI |
| **Core Analysis** | Rider behavior, bike type, time patterns, ride duration, station demand |
| **Rider Segments** | Annual Members vs. Casual Riders |
| **Final Output** | Interactive Power BI dashboard + analytical charts + recommendations |

---

<a name="overview"></a>
## 📖 Overview

Cyclistic is a fictional bike-share company used in the Google Data Analytics case study. The central business question is whether **casual riders and annual members use Cyclistic bikes differently**.

This project analyzes 12 months of historical trip data to identify meaningful behavioral differences between the two rider groups. The analysis moves from raw monthly CSV files through SQL-based data preparation, validation, cleaning, transformation, feature engineering, and exploratory analysis before the final data is visualized in Power BI.

The objective is not simply to describe ride activity, but to translate rider behavior into **practical marketing opportunities that may encourage casual riders to become annual members**.

---

<a name="problem-statement"></a>
## 🎯 Problem Statement

### Business Task

**How do annual members and casual riders use Cyclistic bikes differently?**

The analysis was designed to identify differences in:

- Ride frequency and overall usage
- Bike-type preferences
- Monthly and seasonal behavior
- Weekday vs. weekend activity
- Hourly riding patterns
- Average ride duration
- High-demand starting and ending stations

These patterns can help Cyclistic's marketing team design targeted strategies to improve **casual-to-annual membership conversion**, supporting future revenue and growth.

### Key Stakeholders

- **Cyclistic Marketing Analytics Team** — analyzes and reports rider behavior to support marketing decisions.
- **Cyclistic Executive Team** — evaluates and approves proposed marketing programs.
- **Lily Moreno, Director of Marketing** — the project manager and business stakeholder in the case study.

### Expected Deliverables

1. Clear statement of the business task
2. Description of all data sources used
3. Documentation of data cleaning and manipulation
4. Summary of the analysis
5. Supporting visualizations and key findings
6. Top recommendations based on the analysis

---

## ❓ Business Questions

The analysis was structured around the following questions:

1. How do **annual members and casual riders** differ in overall ride volume?
2. Which **bike types** are preferred by each rider group?
3. How does riding behavior change by **month and season**?
4. How do members and casual riders differ across **weekdays and weekends**?
5. Which **hours of the day** show the highest activity for each rider type?
6. How does **average ride duration** differ between members and casual riders?
7. Which **starting and ending stations** are most associated with each rider segment?
8. What behavioral patterns can be used to support **membership marketing and conversion strategies**?

---

<a name="dataset"></a>
## 📂 Dataset

### Data Source

The project uses Cyclistic/Divvy historical trip data provided through the public Divvy trip-data source and made available by **Motivate International Inc.** under its data license.

- **Trip data source:** https://divvy-tripdata.s3.amazonaws.com/index.html
- **Data license:** https://divvybikes.com/data-license-agreement

### Data Coverage

The analysis uses **12 monthly CSV files covering December 2024 through November 2025**.

Each row represents an individual bike trip, with fields covering information such as:

- Ride identifier
- Rideable/bike type
- Trip start and end timestamps
- Start and end station information
- Geographic coordinates
- Rider type (`member` / `casual`)

### Data Privacy

The public dataset does **not contain personally identifiable rider information**. Rider-level personal information cannot be used to connect trips with payment credentials or identify individual customers.

### Data Credibility

The source was considered appropriate for this analysis because it is:

- **Reliable** — collected from the original bike-share data source
- **Original** — directly sourced from the provider
- **Comprehensive** — contains the 12 months required for the analysis
- **Current for the project period** — covers the selected historical analysis window
- **Public and cited** — released under the applicable data license

---

<a name="tools-technologies"></a>
## 🛠️ Tools & Technologies

| Tool / Technology | Purpose |
|---|---|
| **PostgreSQL** | Data import, consolidation, exploration, cleaning, validation, transformation and analysis |
| **SQL** | `UNION ALL`, aggregation, `CASE`, `TRIM`, `COUNT`, `GROUP BY`, `HAVING`, `LENGTH`, `EXTRACT`, `TO_CHAR`, filtering and table transformation |
| **Power BI** | Interactive dashboard, KPIs, charts, filters and analytical reporting |
| **DAX** | Dashboard measures and calculated logic |
| **CSV** | Source and processed data format |
| **Google Drive** | Storage and sharing of the large processed dataset and PBIX report |

---

<a name="methodology"></a>
## 🔄 Methodology

The project follows the **Ask → Prepare → Process → Analyze → Share → Act** workflow from the Google Data Analytics framework.

```text
ASK
  ↓
PREPARE
  ↓
PROCESS
  ↓
ANALYZE
  ↓
SHARE
  ↓
ACT
```

### 1. Ask

Defined the business task as understanding how annual members and casual riders use Cyclistic differently and how those differences can inform a membership-growth strategy.

### 2. Prepare

Collected the 12 monthly historical trip datasets for **December 2024–November 2025** and prepared them for analysis in PostgreSQL.

### 3. Process

The raw monthly files were imported into PostgreSQL and consolidated into a single table named:

```text
2025_Trips_Combined_Data
```

#### Consolidation

All 12 monthly tables were combined using `UNION ALL`, producing:

> **5,590,832 rows × 13 columns**

#### Structural Validation

`information_schema.columns` was used to inspect:

- Column names
- Data types
- Character lengths
- Numeric precision
- Nullability

This validated the combined table structure before cleaning and analysis.

#### Missing-Value Checks

NULL and blank values were checked across the major fields.

Key findings before cleaning:

| Field / Issue | Records |
|---|---:|
| Missing start-station information | **1,186,938** |
| Missing end-station information | **1,244,036** |
| Missing end latitude / longitude | **5,544** |

`TRIM()` and `CASE WHEN` logic were used to identify both true NULLs and blank text values.

#### Duplicate Validation

Records were grouped by `ride_id` with `HAVING COUNT(*) > 1`.

**Result: 0 duplicate ride IDs** were identified, confirming that each trip record was unique by `ride_id` in the combined dataset.

#### Ride ID Consistency

`LENGTH(ride_id)` was used to check identifier consistency.

**Result: all `ride_id` values followed a 16-character format.**

#### Ride-Type Exploration

Rideable type was compared with rider category to understand how **classic bikes and electric bikes** were used by members and casual riders.

#### Ride-Duration Validation / Outlier Detection

`ride_length` was evaluated by subtracting `started_at` from `ended_at`.

Two potential abnormal-duration groups were investigated:

- **5,601 rides longer than 24 hours**
- **146,787 rides lasting 1 minute or less**

These records were treated as potential outliers because extremely long or extremely short durations may not represent normal customer riding behavior.

#### Time-Based Feature Extraction

Additional analysis fields were created from `started_at`:

- `Month_name`
- `Day_Of_Week`
- `Hour_in_a_day`

PostgreSQL functions such as `TO_CHAR()` and `EXTRACT()` were used to derive time attributes.

#### Cleaning and Transformation

Rows with missing or blank key station/geographic fields were removed.

This cleaning step reduced the dataset:

```text
5,590,832 rows
        ↓
1,863,006 rows removed for missing/blank key fields
        ↓
3,727,826 rows
        ↓
31,330 abnormal-duration rows removed
        ↓
3,696,496 final cleaned rows
```

A calculated `ride_length` time field was then added, followed by month, weekday, and hour features for time-based analysis.

### 4. Analyze

The final cleaned dataset was exported as a CSV and used for exploratory analysis and Power BI reporting.

The analysis focused on:

- Rider-type distribution
- Bike-type distribution
- Monthly trends
- Weekly patterns
- Hourly ride activity
- Ride-duration behavior
- High-volume starting stations
- High-volume ending stations

### 5. Share

The cleaned dataset was imported into **Power BI** to build an interactive dashboard containing KPIs, charts, rider/bike filters and analytical visuals.

Six additional analytical charts were created for deeper analysis of temporal, duration and station-level behavior.

### 6. Act

The observed behavioral differences were translated into marketing recommendations focused on **weekend usage, seasonal demand, longer recreational rides and membership value**.

---


<a name="dashboard-output"></a>
## 📊 Dashboard / Output

### Interactive Power BI Dashboard

The final Power BI dashboard combines KPI cards, distribution charts, trend analysis and interactive filters.

### Dashboard KPIs

The dashboard reports approximately:

| KPI | Value |
|---|---:|
| **Total Rides** | **4.0M** |
| **Member Rides** | **2.4M** |
| **Casual Rides** | **1.3M** |
| **Member Share** | **64.3%** |
| **Casual Share** | **35.7%** |
| **Classic Bike Share** | **53.2%** |
| **Electric Bike Share** | **46.8%** |
| **Average Ride Length** | **15.9 minutes** |

> **Data consistency note:** The Power BI dashboard screenshot in the project documentation displays approximately **4.0M total rides**, while the documented final cleaned SQL dataset contains **3,696,496 rows**. The member and casual KPI cards total approximately **3.7M**. This README preserves the dashboard figures as presented in the report; before final publication, the dashboard KPI should be verified against the final cleaned dataset so the displayed total exactly matches the source used for reporting.

### Dashboard Visuals

The dashboard includes:

- Bike Type Distribution
- Rider Type Distribution
- Monthly Ride Trend
- Bike Type by Rider Type
- Ride Duration Distribution
- Day-of-Week Analysis
- Top 10 Starting Stations
- Hourly Ride Pattern
- Interactive filters for **Rider Type, Bike Type and Month**

### Power BI Measures / Calculated Logic

The dashboard includes measures for:

- Total Rides
- Member Rides
- Casual Rides
- Member %
- Casual %
- Classic Bike Rides
- Classic Bike %
- Electric Bike Rides
- Electric Bike %
- Average Ride Length
- Top 10 Station Rides

A `SWITCH`-based calculated column was also used to group rides into duration bands ranging from **0–10 minutes through 60+ minutes**.

### Project Files

- **Final cleaned dataset (~900 MB):** [Google Drive – Cleaned Cyclistic Dataset](https://drive.google.com/file/d/1UWzsETQzfhujBkxaeDiulgJXj3mQb_q9/view?usp=sharing)
- **Original Power BI report:** [Google Drive – Power BI Dashboard & Visualizations](https://drive.google.com/file/d/1EhTfliH65ODPrrIYYZ_e7wwUhWoJcu8A/view?usp=drive_link)

> **Repository note:** A ~900 MB cleaned CSV may be better stored externally rather than committed directly to a standard Git repository. Keep the README and analytical code in GitHub, and provide the dataset through the documented external link.

---

<a name="key-insights"></a>
## 🔍 Key Insights

### 1. Member vs. Casual Rider Mix

Annual members account for the majority of rides, contributing approximately **64%** of total trips, while casual riders contribute approximately **36%**.

This shows that members generate most ride volume, while casual riders still represent a substantial customer segment with potential for membership conversion.

### 2. Bike-Type Preference

**Classic bikes** account for approximately **53%** of total rides, slightly ahead of **electric bikes at approximately 47%**.

Both bike types are widely used, with only a modest difference in overall share.

### 3. Strong Seasonal Pattern

Ride volume rises through spring and summer and reaches its highest levels around the **July–September** period, before declining during late autumn and winter.

Casual riders show a stronger seasonal swing than members, suggesting greater sensitivity to favorable weather and recreational demand.

### 4. Weekday vs. Weekend Behavior

Members show more consistent activity from **Monday through Friday**, while casual riders become relatively more active on **Saturday and Sunday**.

This pattern suggests that members use Cyclistic more regularly for routine travel, while casual riders are more associated with leisure and recreational trips.

### 5. Distinct Hourly Usage Patterns

Member activity has strong peaks around:

- **7–8 AM**
- **4–6 PM**

These peaks are consistent with regular commuting or structured daily travel patterns.

Casual activity is more evenly distributed across afternoon and evening hours.

### 6. Ride Duration Difference

Casual riders consistently have **longer average ride durations** than annual members.

Their average duration also increases during warmer months and weekends, reinforcing the pattern of recreational and flexible travel.

Members show shorter and more stable ride durations, which is consistent with routine, time-efficient travel.

### 7. Station-Level Behavioral Differences

Casual riders are highly represented at recreational and tourist-oriented stations such as:

- **DuSable Lake Shore Dr & Monroe St**
- **Navy Pier**
- **Streeter Dr & Grand Ave**

Members show stronger activity around commuter and business-oriented locations such as:

- **Kingsbury St & Kinzie St**
- **Clinton St & Washington Blvd**
- **Canal St & Madison St**

This geographic difference further supports the distinction between **leisure-oriented casual usage** and **routine-oriented member usage**.

---


<a name="business-recommendations"></a>
## 💡 Business Recommendations

### 1. Introduce Weekend-Focused Membership Discounts

Target casual riders with weekend-oriented annual membership promotions at high-traffic recreational and tourist locations. Promotional messaging can be placed near stations with strong casual demand, including Navy Pier, DuSable Lake Shore Dr & Monroe St, and Streeter Dr & Grand Ave.

### 2. Run Seasonal and Summer Membership Campaigns

Casual usage increases substantially during warmer months. Cyclistic can use summer-focused campaigns such as limited-time membership offers, promotional pricing, coupon codes or trial-oriented offers to encourage casual riders to convert during peak-demand periods.

### 3. Reward Longer and Frequent Rides

Because casual riders tend to take longer recreational trips, membership plans could include usage-based incentives such as ride credits, long-duration ride benefits or rewards after reaching defined usage milestones.

### 4. Emphasize Long-Term Membership Value

Marketing can highlight the convenience and potential long-term value of annual membership for frequent casual riders. Messaging should connect membership benefits to repeated usage and regular travel needs rather than relying only on generic promotions.

---


## 📈 Results & Conclusion

The analysis identifies a clear behavioral distinction between the two rider groups:

> **Annual members primarily demonstrate routine, weekday-oriented and commuter-like riding behavior, while casual riders show stronger weekend, seasonal and longer-duration usage associated with leisure and recreational travel.**

The most actionable opportunity is therefore to **meet casual riders where and when they already ride** — especially during weekends, warm-weather months and around recreational destinations — and communicate membership value in a way that matches their usage behavior.

The Power BI dashboard makes these differences easy to explore through interactive rider, bike and month filters, enabling stakeholders to move from aggregate trends to specific behavioral segments.

---

<a name="how-to-run"></a>
## ▶️ How to Run / Reproduce the Project

### Prerequisites

Install or have access to:

- **PostgreSQL**
- **pgAdmin / PostgreSQL client**
- **Microsoft Power BI Desktop**



### Step 1 — Obtain the Raw Data

Download the 12 monthly Cyclistic/Divvy trip-data CSV files covering **December 2024 through November 2025** from:

https://divvy-tripdata.s3.amazonaws.com/index.html


### Step 2 — Create the PostgreSQL Database and Import the Monthly Data

I created a dedicated PostgreSQL database for the Cyclistic project:

```text
Cyclistic_Bike_Rides
```

Inside this database, I created separate PostgreSQL tables for each of the 12 monthly CSV files and imported the corresponding trip data into them.

The 12 monthly tables were:

```text
trips_2024_12
trips_2025_01
trips_2025_02
trips_2025_03
trips_2025_04
trips_2025_05
trips_2025_06
trips_2025_07
trips_2025_08
trips_2025_09
trips_2025_10
trips_2025_11
```


### Step 3 — Combine the Monthly Tables

After creating and importing all 12 monthly tables, I used `UNION ALL` to combine the complete **December 2024–November 2025** trip data into a single consolidated table.

The combined table was created as:

```text
2025_Trips_Combined_Data
```

The combined raw dataset contains:

```text
5,590,832 rows × 13 columns
```



### Step 4 — Validate the Data Structure

Inspect the table through `information_schema.columns` and verify column names, data types, lengths, precision and nullability.

### Step 5 — Profile Data Quality

Run SQL checks for:

- NULL values
- Blank text values
- Duplicate `ride_id` values
- `ride_id` length consistency
- Missing station information
- Missing geographic coordinates
- Abnormal ride durations

### Step 6 — Clean and Transform

Apply the documented filters to remove records with missing key station/geographic fields and abnormal trip durations.

Create:

- `ride_length`
- `Month_name`
- `Day_Of_Week`
- `Hour_in_a_day`

### Step 7 — Export the Clean Dataset

Export the final processed data to CSV.

Expected final row count:

```text
3,696,496 rows
```

### Step 8 — Build the Power BI Report

Import the cleaned CSV into Power BI and recreate/refresh:

- KPI cards
- Rider distribution
- Bike distribution
- Monthly trends
- Weekly trends
- Hourly trends
- Ride-duration analysis
- Top station analysis

Add the documented DAX measures and duration-band logic.

### Step 9 — Review the Business Findings

Use the dashboard to compare member and casual behavior and translate the results into targeted marketing recommendations.

---

<a name="repository-structure"></a>
## 📁 Recommended Repository Structure

```text
Cyclistic-Bike-Share-Analysis/
│
├── README.md
│
├── data/
│   └── README.md                  # Data source and access instructions
│
├── sql/
│   └── cyclistic_analysis.sql    # PostgreSQL queries / cleaning / analysis
│
├── powerbi/
│   └── Cyclistic_Dashboard.pbix  # Power BI report (when repository size permits)
│
├── dashboard/
│   └── dashboard_preview.png      # Dashboard screenshot
│
├── docs/
│   └── Cyclistic_Documentation.pdf
│
└── images/
    └── analytical_charts.png
```

> **Large-file guidance:** The final cleaned CSV is approximately **900 MB**. For a recruiter-friendly repository, keep large datasets outside the Git repository and document the access location rather than committing oversized raw/processed files directly.

---

## 📚 Documentation & Supporting Resources

- **Final cleaned dataset:** [Google Drive](https://drive.google.com/file/d/1UWzsETQzfhujBkxaeDiulgJXj3mQb_q9/view?usp=sharing)
- **Power BI `.pbix` report:** [Google Drive](https://drive.google.com/file/d/1EhTfliH65ODPrrIYYZ_e7wwUhWoJcu8A/view?usp=drive_link)
- **Original trip-data source:** https://divvy-tripdata.s3.amazonaws.com/index.html
- **Data license:** https://divvybikes.com/data-license-agreement

---

## 🎓 Project Context

This project was completed as part of the **Google Data Analytics Professional Certificate Capstone Project**, using the Cyclistic bike-share case study to demonstrate an end-to-end analytical workflow.

The project demonstrates practical skills in:

- Business problem definition
- Data preparation and quality assessment
- SQL-based data transformation
- Large dataset handling
- Feature engineering
- Exploratory data analysis
- Power BI dashboard development
- DAX-based reporting logic
- Insight generation
- Data storytelling
- Business recommendation development

---


<a name="future-work"></a>
## 🔮 Future Work

Potential extensions of this analysis include:

- Testing membership-conversion campaigns against future trip behavior
- Adding weather and holiday data to quantify external demand drivers
- Comparing station-level conversion opportunities over time
- Building a conversion propensity model using behavioral features
- Tracking campaign performance and membership uptake after implementation
- Automating the SQL-to-Power BI refresh workflow

These extensions would move the project from descriptive analysis toward **predictive and decision-oriented analytics**.

---

## 👤 Author & Contact

**Abhijeet Singh**

Data Analytics | SQL | Python | Power BI | Google BigQuery | Business Analytics

- **GitHub:** [Abhijeet-Singh-data-analytics](https://github.com/Abhijeet-Singh-data-analytics)
- **Portfolio:** [Professional Portfolio](https://overjoyed-rifle-e18.notion.site/Professional-PORTFOLIO-98290254d3fb83668b1f0131ebc430a1?pvs=74)
- **Email:** [abhijeetsingh7564256@gmail.com](mailto:abhijeetsingh7564256@gmail.com)

---

## ⭐ Project Takeaway

> **The key business insight is not simply that members ride more — it is that members and casual riders use Cyclistic for different purposes. Members show routine, weekday and commuting-oriented behavior, while casual riders show stronger weekend, seasonal, recreational and longer-duration patterns. These behavioral differences create clear opportunities for targeted membership conversion strategies.**

---

### Repository Notes

This README is intentionally designed as the **high-level entry point** to the project. Detailed SQL, dashboard logic, source files and the complete project documentation should be stored separately in the repository and linked here using relative paths once the final repository structure is established.
