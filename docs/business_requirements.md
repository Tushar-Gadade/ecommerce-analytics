# E-Commerce Revenue Leakage & Customer Retention Analytics

## 1. Project Overview

This project analyzes historical e-commerce marketplace data to investigate sales performance, revenue leakage proxies, customer retention, seller performance, delivery efficiency and customer satisfaction.

The project aims to generate reproducible analytical findings and evidence-based business recommendations.

## 2. Business Problem

The marketplace requires a comprehensive understanding of:

- Merchandise value associated with cancelled and unavailable orders.
- Customers who do not make repeat purchases.
- Underperforming sellers, product categories and geographical regions.
- Delivery delays and their association with customer satisfaction.
- Sales trends and opportunities for business improvement.

The project will investigate these concerns using historical data rather than assuming they are confirmed business problems.

## 3. Business Objectives

- Analyze delivered merchandise value and sales trends.
- Measure cancellation and unavailable order rates.
- Quantify observed merchandise value associated with cancelled and unavailable orders.
- Measure missing item-value coverage.
- Analyze customer purchasing behavior and retention.
- Identify valuable and potentially inactive customer segments.
- Evaluate seller and delivery performance.
- Investigate the relationship between delivery delays and customer reviews.
- Generate measurable business recommendations.

## 4. Stakeholders

- Senior Management
- Finance Team
- Marketing Team
- Operations Team
- Seller Management Team
- Customer Experience Team

These are proposed stakeholders for the analytical case study.

## 5. Business Questions

1. How does delivered merchandise value change over time?
2. Which product categories generate the highest delivered merchandise value?
3. What percentage of orders are cancelled or unavailable?
4. How much known merchandise value is associated with cancelled and unavailable orders?
5. What proportion of these orders has usable item-value information?
6. Which sellers, categories and regions exhibit poor performance?
7. What percentage of customers make repeat delivered purchases?
8. How does monthly customer cohort retention change over time?
9. Which customer segments are valuable or potentially inactive?
10. How are delivery delays associated with customer review scores?
11. What business actions could improve marketplace performance?

## 6. Dataset

Source: Olist Brazilian E-Commerce Public Dataset

URL: https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

Expected order count: Approximately 100,000
Expected period: 2016-2018
Currency: BRL (Brazilian real)

Expected datasets:

- Customers
- Orders
- Order Items
- Order Payments
- Order Reviews
- Products
- Sellers
- Geolocation
- Product Category Name Translation

Actual filenames, schemas, row counts and date coverage will be verified after downloading the dataset.

## 7. Analytical Approaches

### Descriptive Analytics

Summarize historical sales, order statuses, customer activity and operational performance.

### Diagnostic Analytics

Investigate patterns and associations involving cancellations, seller performance, delivery delays and customer reviews.

### Prescriptive Analytics

Recommend business improvements based on validated findings and explicitly stated scenario assumptions.

### Predictive Analytics

Outside the mandatory project scope.

## 8. Key Performance Indicators

KPI stands for Key Performance Indicator.

Proposed performance indicators:

- Delivered Gross Merchandise Value (GMV)
- Delivered Order Count
- Average Order Value (AOV)
- Cancellation Rate
- Unavailable Order Rate
- Observed Revenue Leakage Proxy
- Known Item-Value Coverage
- Repeat Purchase Rate
- Cohort Retention Rate
- Late Delivery Rate
- Average Delivery Duration
- Average Review Score
- Monthly GMV Growth

Detailed definitions, formulas, denominators, filters and missing-data policies will be documented in Task 08.

## 9. Project Scope

### In Scope

- Data collection and inspection
- Data cleaning and transformation
- ETL (Extract, Transform, Load) pipeline
- PostgreSQL database development
- SQL (Structured Query Language) analysis
- Sales analysis
- Revenue leakage proxy analysis
- Customer retention analysis
- RFM (Recency, Frequency, Monetary) segmentation
- Cohort analysis
- Statistical hypothesis testing
- Business improvement scenarios
- Power BI (Business Intelligence) reporting
- Data validation
- Business recommendations
- GitHub documentation

### Out of Mandatory Scope

- Machine learning prediction models
- Sales forecasting
- Real-time data processing
- E-commerce website development
- Cloud deployment
- Automated commercial decision-making

## 10. Technology Stack

- Python: Data processing and analytics
- Pandas: Tabular data manipulation
- NumPy: Numerical computation
- Jupyter Notebook: Interactive analysis
- PostgreSQL: Relational database management
- pgAdmin: PostgreSQL administration
- SQL: Relational data querying
- SQLAlchemy: Python database toolkit
- Matplotlib: Data visualization
- Seaborn: Statistical visualization
- SciPy: Statistical analysis
- Excel: Data exploration and reconciliation
- Power BI: Business reporting
- DAX (Data Analysis Expressions): Analytical calculations
- Power Query: Data connection and transformation
- Git: Version control
- GitHub: Repository hosting and portfolio documentation

## 11. Expected Deliverables

- Reusable Python ETL pipeline
- Validated PostgreSQL database
- 25-30 meaningful SQL queries
- Customer retention analysis
- Customer segmentation analysis
- Monthly cohort retention analysis
- Statistical analysis
- Five Power BI report pages
- Data validation report
- At least ten evidence-backed insights if supported
- Business recommendations
- Executive summary
- Reproducible GitHub repository

## 12. Analytical Limitations

- The dataset is historical and does not represent current marketplace performance.
- Delivered GMV is not company net revenue or profit.
- Revenue leakage is an observed merchandise-value proxy, not confirmed financial loss.
- Missing item values must not be assumed to represent zero loss.
- Cancelled and unavailable orders must be distinguished.
- Customers who do not return are not necessarily confirmed churned customers.
- Statistical associations do not establish causation.
- Business improvement scenarios do not represent realized financial savings.
- All findings must be validated against actual data.

## 13. Success Criteria

The project will be considered successful when:

- Data processing is reproducible.
- Database tables and analytical queries are validated.
- Business metrics have consistent definitions.
- Dashboards contain accurate and meaningful results.
- Recommendations are supported by evidence.
- Missing data and analytical limitations are documented.
- Another analyst can reproduce the project.
- The developer can confidently explain the implementation, analytical methodology and business decisions during an interview.