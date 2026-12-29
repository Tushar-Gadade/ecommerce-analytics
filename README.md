# E-Commerce Revenue Leakage & Customer Retention Analytics

An end-to-end data analytics portfolio project using the Olist Brazilian e-commerce dataset. The project investigates sales performance, observable revenue leakage, customer retention and delivery reliability through a reproducible Python–PostgreSQL–Power BI workflow.

[Executive summary](reports/executive_summary.pdf) · [Power BI report](dashboards/ecommerce_analytics.pbix) · [Business insights](reports/business_insights.md) · [Validation report](reports/validation_report.md)

## Business objectives

- Quantify delivered merchandise sales and identify monthly, geographical and product-category trends.
- Estimate observable merchandise value associated with cancelled and unavailable orders, while measuring missing-value coverage.
- Assess repeat purchasing, new versus returning customers, cohort retention and RFM (recency, frequency, monetary value) segments.
- Evaluate delivery performance, freight costs, review scores and seller-level operational indicators.
- Translate validated findings into measurable business recommendations and transparent scenario assumptions.

## Key results

Full historical dataset; monetary values are in Brazilian reais (BRL).

| Metric | Result |
|---|---:|
| Total orders | 99,441 |
| Delivered orders | 96,478 |
| Delivered gross merchandise value (GMV) | R$13,221,498.11 |
| Average order value | R$137.04 |
| Delivered customers | 93,358 |
| Repeat customers | 2,801 |
| Repeat purchase rate | 3.00% |
| Cancelled or unavailable orders | 1,234 |
| Observable leakage proxy | R$97,242.96 |
| Leakage value coverage | 37.84% |
| Late delivery rate | 6.77% |
| Average delivery duration | 12.56 days |
| Average freight per delivered order | R$22.79 |
| Average review score | 4.16 / 5 |

### Business findings and recommendations

| Finding | Recommended action |
|---|---|
| Late orders averaged 2.27/5 in reviews versus 4.29/5 for on-time or early orders. | Investigate delivery delays and pilot seller and logistics interventions. |
| Only 3.00% of delivered customers purchased more than once; weighted Month 1 cohort retention was 0.48%. | Test second-purchase incentives and measure incremental retention. |
| Of 1,234 affected orders, only 467 had known merchandise value. | Improve cancellation and unavailable-order value capture before estimating total financial exposure. |
| Known affected merchandise value was R$97,242.96. | Prioritize preventable cancellation and availability issues; monitor measured impact. |
| 55,799 customers (59.77%) were classified as potentially inactive in the RFM snapshot dated 1 September 2018. | Pilot targeted reactivation against a control group. |
| November 2017 recorded the highest observed monthly delivered GMV, R$987,765.37. | Review comparable peak periods for demand, stock and fulfillment risks. |

A sensitivity analysis illustrates how a 20% reduction in known affected merchandise value and a 75% delivery conversion assumption would translate into R$14,586.44 of additional delivered GMV. This is a hypothetical scenario, not a prediction or demonstrated financial gain.

Full evidence, assumptions and proposed interventions are documented in [business insights](reports/business_insights.md) and [business recommendations](reports/business_recommendations.md).

## Dataset and attribution

- **Source:** [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce).
- **Period:** 2016–2018.
- **Coverage:** 99,441 orders and 112,650 order items, along with customers, sellers, products, payments, reviews, geolocation and product-category translations.
- **Provenance:** Anonymized historical marketplace data supplied by Olist.
- **Dataset license:** [Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International (CC BY-NC-SA 4.0)](https://creativecommons.org/licenses/by-nc-sa/4.0/).

The project cleans, transforms, joins and aggregates the source data and adds derived analytical fields and measures. It is an educational portfolio analysis, not an official Olist report or a commercial deployment. Olist is credited as the source; no endorsement is implied. Source data and data-derived materials remain subject to the original dataset license, including attribution, noncommercial use and applicable share-alike requirements. Review that license before redistribution or reuse, including of data embedded in the PBIX. No separate permissive software license is asserted for the project code.

Raw and processed CSV datasets are not tracked in Git. The Power BI file uses Import mode and contains imported analytical data.

## Technology stack

| Component | Tools and techniques |
|---|---|
| Data engineering | Python, Pandas, NumPy, SQLAlchemy, Psycopg, python-dotenv |
| Database | PostgreSQL, pgAdmin 4, relational schema, SQL views, indexing |
| Analytical methods | SQL joins, aggregations, CTEs, window functions, RFM, cohort analysis, sensitivity analysis |
| Statistics and visualization | SciPy, Matplotlib, Seaborn, Jupyter |
| Business intelligence | Power BI Desktop, Power Query, DAX, dimensional modelling |
| Development and reproducibility | VS Code, PowerShell, Git, GitHub, pinned Python dependencies |

## Architecture

```mermaid
flowchart LR
    A[Olist raw CSVs] --> B[Python ETL and data quality]
    B --> C[Processed CSVs]
    B --> D[PostgreSQL - 12 tables]
    D --> E[SQL analytics and views]
    C --> F[Jupyter analytical notebooks]
    F --> G[Retention, RFM and cohort CSVs]
    D --> H[Power BI model and DAX]
    G --> H
    E --> I[KPI reconciliation]
    C --> I
    H --> I
    H --> J[Four-page report]
    I --> K[Validated findings and recommendations]
    J --> K
```

The database separates order and order-item facts to avoid accidental double-counting. See the [entity-relationship diagram](docs/er_diagram.png), [data dictionary](docs/data_dictionary.md) and [KPI definitions](docs/kpi_definitions.md).

The Power BI model uses two fact tables (FactOrder and FactItem), four shared or relevant dimensions (DimDate, DimCustomer, DimProduct and DimSeller), and six active one-to-many relationships with single-direction filtering. Customer retention, cohort and RFM summaries are separate, precomputed historical inputs.

## Power BI dashboard

The [Power BI report](dashboards/ecommerce_analytics.pbix) contains four pages:

| Page | Purpose |
|---|---|
| Executive Overview | Delivered GMV, AOV, customer and order counts, monthly sales, state and product-category performance |
| Revenue Leakage | Cancelled/unavailable order trends, observable leakage, coverage, category breakdown and seller scorecard |
| Intelligence | Repeat purchases, new and returning customers, cohort retention and historical RFM segments |
| Operations | Late delivery rate, delivery duration, freight, review scores and seller performance |

Date slicers, contextual tooltips, page navigation and grain-appropriate visual interactions support exploration. The Intelligence page is a fixed historical analytical view rather than a dynamically recalculated RFM or cohort model.

### Dashboard screenshots

#### Executive Overview

![Executive Overview dashboard](dashboards/screenshots/executive_overview.png)

#### Revenue Leakage

![Revenue Leakage dashboard](dashboards/screenshots/revenue_leakage.png)

#### Customer Intelligence

![Customer Intelligence dashboard](dashboards/screenshots/customer_intelligence.png)

#### Operations

![Operations dashboard](dashboards/screenshots/operations.png)

## Repository structure

```text
ecommerce-analytics/
├── dashboards/       # Power BI report
├── docs/             # Requirements, ER diagram, data dictionary, KPI definitions, progress
├── notebooks/        # Eight analytical notebooks
├── reports/          # Data quality, validation, business insights and executive summary
├── sql/              # Schema, SQL analytics, views and reconciliation
├── src/              # Extraction, transformation, validation, loading and reconciliation
├── .env.example      # Database configuration template
├── .gitignore
├── requirements.txt  # Pinned dependencies
└── README.md
```

Local-only directories generated during setup: `.venv/`, `data/raw/` and `data/processed/`. The local `.env` file is also excluded from Git.

### Python analytical notebooks

| Notebook | Analysis |
|---|---|
| [01_data_understanding](notebooks/01_data_understanding.ipynb) | Data structure, completeness and quality |
| [02_eda](notebooks/02_eda.ipynb) | Exploratory sales and customer analysis |
| [03_customer_retention](notebooks/03_customer_retention.ipynb) | Customer frequency, new and returning customers |
| [04_rfm_analysis](notebooks/04_rfm_analysis.ipynb) | RFM scoring and customer segmentation |
| [05_cohort_analysis](notebooks/05_cohort_analysis.ipynb) | Monthly customer cohort retention |
| [06_delivery_analysis](notebooks/06_delivery_analysis.ipynb) | Delivery and review performance |
| [07_statistical_analysis](notebooks/07_statistical_analysis.ipynb) | Correlation and nonparametric hypothesis testing |
| [08_scenario_analysis](notebooks/08_scenario_analysis.ipynb) | Leakage sensitivity and what-if scenarios |

## Reproduce the project

The workflow was tested on Windows with Python 3.14.7, PostgreSQL 18.7, PowerShell, Jupyter and Power BI Desktop. The pinned requirements file reflects the tested environment; compatibility with other Python versions or operating systems has not been established.

### 1. Clone and install dependencies

Run in PowerShell:

```powershell
git clone https://github.com/Tushar-Gadade/ecommerce-analytics.git
Set-Location ecommerce-analytics
python -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
.\.venv\Scripts\python.exe -m pip check
```

### 2. Download the data

Create the raw and processed directories:

```powershell
New-Item -ItemType Directory -Force data/raw, data/processed
```

Download and extract the nine CSV files from the linked Kaggle dataset into `data/raw/`, retaining their original filenames. Do not commit these files.

### 3. Configure PostgreSQL

Create a dedicated database from a Query Tool connected to an existing maintenance database such as `postgres`:

```sql
CREATE DATABASE ecommerce_analytics;
```

Connect to the newly created `ecommerce_analytics` database and execute [sql/01_schema.sql](sql/01_schema.sql) in pgAdmin Query Tool.

Create the local environment file:

```powershell
Copy-Item .env.example .env
notepad .env
```

Set the following variables to match the local PostgreSQL configuration:

```dotenv
DB_HOST=localhost
DB_PORT=5432
DB_NAME=ecommerce_analytics
DB_USER=postgres
DB_PASSWORD=<your-local-password>
```

Never commit real credentials. If using an isolated reproducibility database, the loader also permits the name `ecommerce_analytics_repro`; create it, apply the schema there and set `DB_NAME` accordingly.

**Important:** The ETL loader clears and reloads its target tables inside a database transaction. Run it only against a dedicated project database. Its database-name guard is not a substitute for verifying the server, database and credentials before execution.

### 4. Run the ETL pipeline

From the repository root:

```powershell
.\.venv\Scripts\python.exe -m src.load
```

Expected output: nine source files extracted, twelve processed datasets saved, twelve PostgreSQL tables populated and verified, and a generated data quality report.

| Data quality result | Count |
|---|---:|
| Passed checks | 64 |
| Warnings | 8 |
| Failed checks | 0 |

Warnings are documented rather than silently discarded; see [data quality report](reports/data_quality_report.md).

### 5. Run SQL analytics and reconciliation

In pgAdmin, connect to the configured project database.

- Execute [09_analytical_views.sql](sql/09_analytical_views.sql) to create the monthly sales and customer summary views.
- Explore [sales analytics](sql/05_sales_analysis.sql), [revenue leakage](sql/06_revenue_leakage.sql), [customer analytics](sql/07_customer_analysis.sql) and [operations analytics](sql/08_operations_analysis.sql).
- Execute [10_reconciliation.sql](sql/10_reconciliation.sql) to generate the full-period and July 2018 KPI results.

Run the independent Pandas reconciliation from the repository root:

```powershell
.\.venv\Scripts\python.exe -m src.reconcile
```

Compare both results against the [validation report](reports/validation_report.md).

### 6. Regenerate customer analytics outputs

Open the notebooks in Jupyter or VS Code, select the project's `.venv` Python interpreter and execute notebooks 03, 04 and 05 from the repository root or the `notebooks/` directory.

These generate four additional CSV files under `data/processed/`:

- `monthly_customers.csv`
- `customer_segments.csv`
- `customer_segment_summary.csv`
- `cohort_retention.csv`

All other analytical notebooks can also be run to reproduce the analysis and figures.

### 7. Open and refresh Power BI

Open [dashboards/ecommerce_analytics.pbix](dashboards/ecommerce_analytics.pbix) in Power BI Desktop. The imported report can be viewed before refreshing.

To refresh against a new installation:

1. Open **File → Options and settings → Data source settings** to inspect the database and file connections.
2. Redirect the PostgreSQL connection to the local server and project database. Supply local credentials when prompted.
3. Open **Transform data** and inspect the **Source** applied step of each CSV query. Set each source to the identically named local file:
   - `monthly_customers` → `data/processed/monthly_customers.csv`
   - `customer_segment_summary` → `data/processed/customer_segment_summary.csv`
   - `cohort_retention` → `data/processed/cohort_retention.csv`
4. Verify each query's headers and final step before selecting **Close & Apply**. Do not rely on the order of entries in Data source settings.
5. Refresh the report and check the KPI values listed above with date filters cleared.

The PBIX has machine-specific source locations; reconfiguring these sources is an expected part of setup.

## Validation and reproducibility

- 18 KPIs reconciled across PostgreSQL, Pandas and DAX for two scopes (full dataset and July 2018): 36/36 checks passed at the tested precision.
- 12 applicable dashboard acceptance tests passed; one planned drill-through test was not applicable because drill-through was not implemented.
- A separate fresh-clone test reproduced dependency installation, ETL, all twelve database table counts, SQL/Pandas KPIs and three customer analytics notebooks.
- All four regenerated customer analytics CSVs had SHA-256 hashes identical to the original outputs.
- The Power BI report was refreshed against the isolated database and regenerated CSVs after correcting its source mappings, with expected report values confirmed.

Validation covered the tested dataset, date scopes and report interactions; it does not establish exhaustive correctness for every filter combination or future dataset.

## Limitations

- Delivered GMV measures merchandise value, not net revenue, profit or cash flow.
- The leakage proxy covers only affected orders with known merchandise value. Coverage of 37.84% prevents treating the proxy as total lost revenue.
- Repeat purchases use the persistent customer identifier and delivered orders within the relevant observation window; they do not establish lifetime loyalty or churn.
- Recent cohorts have shorter observation windows. RFM classifications are a historical snapshot, not current customer status.
- Delivery performance and review scores are associated observationally; the analysis does not establish causation.
- Proposed targets and what-if scenarios are illustrative, not measured improvements or forecasts.
- The data is historical and anonymized; findings are not evidence of Olist's present-day performance.

## Further reading

- [Business requirements](docs/business_requirements.md)
- [Data dictionary](docs/data_dictionary.md)
- [KPI definitions](docs/kpi_definitions.md)
- [Missingness report](reports/missingness_report.md)
- [Dashboard test checklist](reports/dashboard_test_checklist.md)
- [Validation report](reports/validation_report.md)
- [Business insights](reports/business_insights.md)
- [Business recommendations](reports/business_recommendations.md)
- [Executive summary (PDF)](reports/executive_summary.pdf)
