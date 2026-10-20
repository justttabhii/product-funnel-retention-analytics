# Product Funnel, Conversion & Customer Retention Analytics

An end-to-end e-commerce analytics portfolio project using **SQL Server, Python (Pandas), and Power BI** to investigate customer conversion, revenue performance, acquisition channels, device behaviour, and repeat-purchase retention.

## Project Overview

This project transforms user, event, and order data into business insights to answer:

- Where do users drop off between observed funnel stages?
- How does revenue change over time?
- Which acquisition channels have higher observed purchase-event conversion rates?
- How many customers purchase, and what is the average order value?
- How does repeat purchasing vary across monthly customer cohorts?

## Tools & Technologies

- **SQL Server and SSMS:** Data querying, joins, validation, and business analysis
- **Python:** Data validation and business analysis
- **Pandas:** Data manipulation and aggregation
- **Power BI Desktop:** Interactive dashboards and visual reporting
- **Git and GitHub:** Version control and project sharing

## Project Structure

```text
product-funnel-retention-analytics/
├── data/
│   ├── users.csv
│   ├── events.csv
│   ├── orders.csv
│   └── retention_cohort.csv
├── sql/
│   ├── funnel_analysis.sql
│   ├── revenue_analysis.sql
│   ├── channel_analysis.sql
│   ├── device_analysis.sql
│   ├── retention_analysis.sql
│   └── data_quality_checks.sql
├── python/
│   ├── data_validation.py
│   └── business_analysis.py
├── powerbi/
│   └── Product_Funnel_Retention_Dashboard.pbix
├── screenshots/
├── .gitignore
└── README.md
```

## Dataset

The project uses three related CSV files:

| File | Description |
|---|---|
| `users.csv` | User identifiers, signup information, acquisition channels, and devices |
| `events.csv` | Recorded product views, cart additions, checkout starts, and purchase events |
| `orders.csv` | Order identifiers, customer identifiers, timestamps, and revenue |

**Dataset source:** [E-commerce Funnel and Retention Analysis](https://github.com/saksham-ops/ecommerce-funnel-retention-analysis)

The source project describes the dataset as synthetic sample data. The data is used here for portfolio analysis and should not be treated as evidence of real-world customer behaviour.

## Data Validation

Python validation checks were performed on the supplied datasets.

| Check | Result |
|---|---:|
| User records | 6,000 |
| Event records | 11,361 |
| Order records | 1,245 |
| Missing values | 0 across checked columns |
| Duplicate full rows | 0 |
| Duplicate primary IDs | 0 |
| Invalid event/order timestamps | 0 |
| Events or orders with unmatched user IDs | 0 |

These results reflect the checks performed by the project scripts; they do not guarantee that every possible data-quality issue has been ruled out.

## Key Business Findings

### 1. Revenue Performance

| Metric | Result |
|---|---:|
| Total orders | 1,245 |
| Total revenue | 44,672.24 |
| Average order value | 35.88 |
| Unique purchasing customers | 924 |

Revenue is reported without a currency symbol because the source data does not specify a currency.

### 2. Observed Conversion Funnel

| Event stage | Unique users |
|---|---:|
| Product view | 6,000 |
| Add to cart | 2,435 |
| Begin checkout | 1,360 |
| Purchase event | 924 |

The largest difference in observed user counts is between product views and add-to-cart events. This suggests an area to investigate, including product-page relevance, pricing, and the add-to-cart experience.

**Methodology note:** These are distinct-user counts at each event stage. They should not be interpreted as a strictly sequential, same-session funnel without additional event-sequence validation.

### 3. Acquisition Channel Analysis

| Channel | Users with purchase events | Observed purchase rate |
|---|---:|---:|
| Email | 167 | 23.65% |
| Paid Search | 269 | 18.59% |
| Referral | 99 | 16.67% |
| Organic | 316 | 15.67% |
| Social | 73 | 5.90% |

Email has the highest observed purchase rate in this dataset, while Social has the lowest. These rates do not establish campaign profitability or prove that a channel caused the observed differences.

### 4. Device Analysis

| Device | Users | Users with purchase events | Observed purchase rate |
|---|---:|---:|---:|
| Desktop | 2,036 | 526 | 25.83% |
| Tablet | 299 | 37 | 12.37% |
| Mobile | 3,665 | 361 | 9.85% |

Desktop users have a higher observed purchase rate than mobile users in this dataset. A practical follow-up would be to investigate the mobile browsing and checkout experience.

### 5. Customer Retention

The cohort analysis groups customers by the calendar month of their first recorded purchase and measures whether they purchase again in later calendar months.

The analysis shows that repeat purchasing declines in later observed cohort months. The dataset ends in June 2025, so more recent cohorts have fewer follow-up months available.

**Interpretation note:** Month 0 represents the initial purchase month and is 100% by definition. Later months indicate purchasing activity in those calendar months; they do not measure continuous retention or day-based D1, D7, or D30 retention.

## Power BI Dashboard

The Power BI report includes two pages:

### Executive Overview
- KPI cards for total revenue, total orders, average order value, and unique purchasing customers
- Monthly revenue trend
- Customer conversion funnel
- Purchasing customers by acquisition channel

### Customer Retention
- Monthly cohort-retention heatmap
- Cohort-size comparison
- KPI cards for best observed Month 1 retention, cohorts analyzed, and cohort customers
- Key insights about early repeat purchasing and changes across observed cohort months

### Dashboard Screenshots

Screenshots will be stored in the `screenshots/` directory.

- `screenshots/executive_overview.png`
- `screenshots/customer_retention.png`

*Add these image files before publishing the final repository.*

## How to Run

### Python Analysis

Install Pandas:

```bash
pip install pandas
```

From the project root, run:

```bash
python python/data_validation.py
python python/business_analysis.py
```

The scripts expect the CSV files in the project's `data/` directory.

### SQL Server Analysis

1. Open SQL Server Management Studio (SSMS).
2. Connect to your local SQL Server instance.
3. Create or select the `ProductFunnelDB` database.
4. Import the CSV data into the expected `users`, `events`, and `orders` tables.
5. Review the SQL scripts in the `sql/` directory and execute them against the correct database.
6. Check any required datetime-column setup and column names before running the analyses on a fresh database.

The SQL scripts use SQL Server syntax. Table schemas and data types must match the queries.

### Power BI Dashboard

Open `powerbi/Product_Funnel_Retention_Dashboard.pbix` in Power BI Desktop. If necessary, update the data-source paths to point to the CSV files or data source configured on your computer, then refresh the report.

## Limitations

- The dataset is synthetic and may not represent real customer behaviour.
- Purchase events and recorded orders are separate data sources and should be reconciled when interpreting results.
- Funnel stage counts do not by themselves prove a strictly sequential customer journey.
- The source data does not specify a revenue currency.
- Observed channel conversion rates do not establish profitability or causation.
- Calendar-month repeat-purchase retention is not equivalent to day-based D1, D7, or D30 retention.

## Future Improvements

- Validate a strictly sequential, session-aware funnel.
- Add day-based retention metrics if the available data supports them.
- Calculate and document an explicit repeat-purchase rate.
- Add further interactive channel and device analysis where useful.
- Document business recommendations and a testable A/B experiment.

## Author

Developed as a data analytics portfolio project to demonstrate practical skills in SQL Server, Python, data validation, business analysis, customer analytics, and Power BI reporting.