# Cross-Platform KPI Validation Report

## 1. Objective

Validate KPI consistency across PostgreSQL, Pandas and Power BI DAX.

## 2. Methodology

Two observation periods were evaluated:

- Full historical dataset.
- July 2018.

Consistent purchase dates, order statuses, analytical grain,
customer identifiers and eligibility criteria were applied.

## 3. Validation Results

All displayed results matched across PostgreSQL, Pandas and DAX.

| Metric | Full dataset | July 2018 | Status |
|---|---:|---:|---|
| Total orders | 99,441 | 6,292 | PASS |
| Delivered orders | 96,478 | 6,159 | PASS |
| Delivered GMV (BRL) | 13,221,498.11 | 867,953.46 | PASS |
| Average order value (BRL) | 137.04 | 140.92 | PASS |
| Delivered customers | 93,358 | 6,100 | PASS |
| Repeat customers | 2,801 | 58 | PASS |
| Repeat purchase rate | 3.00% | 0.95% | PASS |
| Cancelled orders | 625 | 41 | PASS |
| Unavailable orders | 609 | 18 | PASS |
| Known-value affected orders | 467 | 40 | PASS |
| Leakage proxy (BRL) | 97,242.96 | 17,462.95 | PASS |
| Leakage value coverage | 37.84% | 67.80% | PASS |
| Eligible delivery orders | 96,470 | 6,156 | PASS |
| Late orders | 6,534 | 208 | PASS |
| Late delivery rate | 6.77% | 3.38% | PASS |
| Average delivery days | 12.56 | 8.96 | PASS |
| Average freight (BRL) | 22.79 | 25.95 | PASS |
| Average review score | 4.16 | 4.32 | PASS |

## 4. Acceptance Criteria

- Counts: exact match.
- Monetary values: absolute difference <= BRL 0.01.
- Rates: difference <= 0.01 percentage points.
- Other averages: absolute difference <= 0.01.

## 5. Validation Summary

- Systems evaluated: 3
- Metrics evaluated: 18
- Observation periods: 2
- Metric-period checks: 36
- Passed: 36
- Failed: 0
- Match rate: 100%
- Discrepancies at tested precision: None

## 6. Reproducibility

PostgreSQL:
sql/10_reconciliation.sql

Python:
src/reconcile.py

Execution command:
python -m src.reconcile

Power BI:
dashboards/ecommerce_analytics.pbix

Validation method:
DAX Query View with full-period and date-filtered calculations.

## 7. Limitations

- Matching aggregated KPIs does not prove correctness
  for every possible filter combination.
- Monetary and average results were compared at
  two-decimal precision.
- July 2018 repeat purchase rate measures repeat purchases
  within July, not the monthly returning-customer share.
- Leakage represents known affected merchandise value,
  not confirmed financial loss.
- Missing merchandise values limit leakage coverage.
- Visual interactions, navigation and other dashboard
  behaviours require separate report testing.

## 8. Conclusion

All 36 metric-period checks passed across PostgreSQL,
Pandas and Power BI DAX.

The tested KPIs are consistent across all three systems,
including the July 2018 filtered observation period.