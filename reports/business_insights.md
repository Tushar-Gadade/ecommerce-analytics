# E-Commerce Business Insights

## 1. Objective

Identify actionable business findings using validated
SQL, Python and Power BI analytical results.

Findings are ranked qualitatively by business relevance,
not estimated ROI or confirmed causal impact.

## 2. Key Business Insights

### Insight 1 — Late deliveries are associated with lower satisfaction

Evidence:
- On-time or early delivery average review: 4.29.
- Late delivery average review: 2.27.
- Difference: 2.02 points.
- Low review share: 62.36% for late deliveries versus
  9.23% for on-time or early deliveries.
- Mann–Whitney U test: p < 0.001.
- Rank-biserial effect size: -0.638.

Population:
95,824 eligible reviewed orders, comprising 6,381 late
and 89,443 on-time or early deliveries.

Business significance:
Delivery reliability is an important customer
experience improvement opportunity.

Limitation:
Statistical association does not establish causation.

Source:
notebooks/06_delivery_analysis.ipynb
notebooks/07_statistical_analysis.ipynb

### Insight 2 — Repeat purchasing is uncommon

Evidence:
- Delivered customers: 93,358.
- Repeat customers: 2,801.
- One-time customers: 90,557.
- Repeat purchase rate: 3.00%.
- Average purchase frequency: 1.0334.

Business significance:
Historical purchasing activity indicates an opportunity
to test second-purchase and retention initiatives.

Limitation:
One-time customers are not confirmed churned customers.

Source:
notebooks/03_customer_retention.ipynb
sql/07_customer_analysis.sql
DAX: Repeat Purchase Rate

### Insight 3 — Observable merchandise leakage exists

Evidence:
- Cancelled and unavailable orders: 1,234.
- Total orders: 99,441.
- Combined affected-order rate: 1.24%.
- Known affected merchandise value: BRL 97,242.96.

Business significance:
Reducing preventable cancellations and unavailable
orders may preserve merchandise sales opportunities.

Limitation:
The measured value is a leakage proxy, not confirmed
financial loss, profit loss or recoverable revenue.

Source:
sql/06_revenue_leakage.sql
DAX: Leakage Proxy

### Insight 4 — Missing merchandise values restrict measurement

Evidence:
- Affected orders: 1,234.
- Orders with known values: 467.
- Orders with missing values: 767.
- Value coverage: 37.84%.

Business significance:
The business cannot reliably quantify total affected
merchandise value from the available records.

Improved data capture would strengthen leakage reporting.

Limitation:
Missing values must not be treated as zero or
extrapolated without justified assumptions.

Source:
sql/06_revenue_leakage.sql
DAX: Leakage Value Coverage

### Insight 5 — Cancellations dominate known leakage value

Evidence:
- Cancelled orders: 625.
- Unavailable orders: 609.
- Cancelled order proxy: BRL 95,235.27.
- Unavailable order proxy: BRL 2,007.69.
- Cancellation share of known leakage: 97.94%.

Business significance:
Cancellation processes deserve investigation because
they account for most of the measurable leakage proxy.

Limitation:
Unequal merchandise value coverage prevents concluding
that cancellations dominate actual total financial loss.

Source:
sql/06_revenue_leakage.sql

### Insight 6 — Next-month cohort retention is low

Evidence:
- Total cohort customers: 93,358.
- Weighted Month 1 retention: 0.48%.
- Cohort retention uses original cohort size as the
  denominator for observable subsequent months.

Business significance:
Early repeat-purchase initiatives may be worth testing.

Limitation:
Month 1 retention differs from overall repeat purchase
rate. Small cohorts and unobserved future periods must
be treated carefully.

Source:
notebooks/05_cohort_analysis.ipynb

### Insight 7 — Potentially inactive customers form the largest segment

Evidence:
- Potentially inactive: 55,799 customers.
- Total RFM customers: 93,358.
- Customer share: 59.77%.
- Historical merchandise value: BRL 7,792,002.24.
- Share of historical monetary value: 58.93%.

Business significance:
The segment provides a starting population for testing
targeted reactivation strategies.

Limitation:
RFM classification uses analytical thresholds and a
historical reference date of 1 September 2018.
It does not establish present-day inactivity or churn.

Source:
notebooks/04_rfm_analysis.ipynb

### Insight 8 — Late delivery remains an operational opportunity

Evidence:
- Eligible delivered orders: 96,470.
- Late deliveries: 6,534.
- Late delivery rate: 6.77%.
- Overall average delivery duration: 12.56 days.
- Late orders average duration: 33.95 days.
- On-time or early orders average duration: 11.00 days.
- July 2018 late delivery rate: 3.38%.

Business significance:
Operational teams should investigate delivery delays,
seller processes and logistics performance.

Limitation:
July's lower rate does not prove sustained improvement.
Seller responsibility cannot be inferred from these
measurements alone.

Source:
sql/08_operations_analysis.sql
notebooks/06_delivery_analysis.ipynb
DAX: Late Delivery Rate
reports/validation_report.md

### Insight 9 — Delivered sales establish a merchandise value baseline

Evidence:
- Total orders: 99,441.
- Delivered orders: 96,478.
- Delivered GMV: BRL 13,221,498.11.
- Average delivered order value: BRL 137.04.

Business significance:
These metrics provide the historical baseline against
which future sales performance can be evaluated.

Limitation:
GMV is merchandise value, not company net revenue
or profit.

Source:
sql/05_sales_analysis.sql
DAX: Delivered GMV
DAX: AOV

### Insight 10 — November 2017 recorded the highest monthly GMV

Evidence:
- November 2017 delivered GMV: BRL 987,765.37.
- Observed increase from October 2017: 52.37%.

Business significance:
The peak month warrants investigation for demand,
inventory and operational capacity planning.

Limitation:
The available data does not establish which campaigns
or external events caused the increase. One historical
peak is insufficient to establish recurring seasonality.

Source:
sql/05_sales_analysis.sql

## 3. Validation

All reported core KPIs are supported by completed
analytical tasks and the cross-platform reconciliation.

No hypothetical outcomes are presented as realized
financial benefits.

## 4. Conclusion

The primary business opportunities concern delivery
reliability, repeat purchasing, cancellation management
and improved leakage data coverage.

Specific interventions, ownership, performance targets
and scenario assumptions will be developed separately
in the business recommendations report.