# E-Commerce Business Recommendations

## 1. Objective

Translate validated analytical findings into prioritized,
measurable business improvement initiatives.

All proposed teams, implementation periods and targets
are illustrative recommendations, not confirmed company plans.

## 2. Prioritized Recommendations

### Recommendation 1 — Improve delivery reliability

Priority: High

Evidence:
- Late delivery rate: 6.77%.
- Late orders: 6,534.
- Average review score: 2.27 for late deliveries versus
  4.29 for on-time or early deliveries.

Actions:
- Investigate recurring delivery delays by seller,
  region and available delivery characteristics.
- Introduce delayed-shipment monitoring.
- Test proactive delivery exception alerts.
- Investigate causes before assigning seller responsibility.

Proposed owner:
Logistics and Operations.

KPIs:
- Late delivery rate.
- Average delivery duration.
- Average review score.

Proposed target:
Reduce the late delivery rate from 6.77% to 5.50%
in a comparable prospective observation period.

Estimated feasibility: Medium.
Potential impact: High.

### Recommendation 2 — Improve leakage measurement

Priority: High

Evidence:
- Affected orders: 1,234.
- Known merchandise values: 467.
- Missing merchandise values: 767.
- Value coverage: 37.84%.

Actions:
- Preserve merchandise value at order creation.
- Investigate why affected orders lack item records.
- Monitor missing-value rates by order status.
- Validate affected merchandise values during ETL.

Proposed owner:
Data Engineering and Business Intelligence.

KPI:
Percentage of affected orders with known merchandise value.

Proposed target:
Achieve at least 80% value coverage for future
affected orders.

Estimated feasibility: Medium.
Potential impact: High.

### Recommendation 3 — Reduce preventable cancellations

Priority: High

Evidence:
- Cancelled orders: 625.
- Cancellation rate: 0.63%.
- Known cancelled merchandise value: BRL 95,235.27.
- Cancellation share of known leakage value: 97.94%.

Actions:
- Collect and categorize cancellation reasons.
- Audit stock availability and order confirmation processes.
- Investigate high-value cancelled orders.
- Introduce inventory and fulfillment exception monitoring.

Proposed owner:
Marketplace Operations and Inventory Management.

KPIs:
- Cancellation rate.
- Unavailable order rate.
- Known affected merchandise value.
- Leakage value coverage.

Proposed target:
Reduce cancellation rate from 0.63% to 0.50%
under comparable measurement conditions.

Estimated feasibility: Medium.
Potential impact: High.

Limitation:
Missing merchandise values prevent reliable estimates
of total cancellation-related financial loss.

### Recommendation 4 — Encourage second purchases

Priority: High

Evidence:
- Repeat purchase rate: 3.00%.
- One-time customers: 90,557.
- Weighted Month 1 cohort retention: 0.48%.

Actions:
- Test post-purchase communication.
- Pilot relevant second-purchase incentives.
- Use treatment and control groups to evaluate outcomes.
- Monitor promotion costs and incremental purchases.

Proposed owner:
CRM and Marketing.

KPIs:
- Month 1 cohort retention.
- Repeat purchase rate.
- Incremental delivered orders.
- Promotion cost.

Proposed target:
Increase Month 1 cohort retention from 0.48% to 0.70%
in comparable, fully observable acquisition cohorts.

Estimated feasibility: Medium.
Potential impact: High.

Limitation:
An increase in repeat purchasing does not necessarily
increase profit if incentive costs exceed benefits.

### Recommendation 5 — Test targeted customer reactivation

Priority: Medium

Evidence:
- Potentially inactive customers: 55,799.
- Customer share: 59.77%.
- Historical merchandise value: BRL 7,792,002.24.

Actions:
- Recalculate RFM using a current customer dataset.
- Test targeted reactivation campaigns on eligible customers.
- Maintain a randomized control group.
- Avoid blanket discounts and unnecessary campaign costs.

Proposed owner:
CRM and Customer Retention.

KPIs:
- Reactivation rate.
- Incremental purchases versus control.
- Campaign cost per incremental purchase.
- Incremental contribution margin, when available.

Proposed success criterion:
Demonstrate positive incremental purchasing behaviour
relative to the control group before expanding the campaign.

Estimated feasibility: Medium.
Potential impact: Medium.

Limitation:
Historical RFM labels do not establish current
customer inactivity or confirmed churn.

### Recommendation 6 — Improve inventory and demand planning

Priority: Medium

Evidence:
- Delivered GMV: BRL 13,221,498.11.
- November 2017 delivered GMV: BRL 987,765.37.
- Highest observed monthly GMV occurred in November 2017.

Actions:
- Investigate high-demand periods and product categories.
- Review inventory availability before anticipated peaks.
- Coordinate seller fulfillment and logistics capacity.
- Validate recurring demand patterns using additional periods.

Proposed owner:
Inventory Planning and Marketplace Operations.

KPIs:
- Delivered GMV.
- Unavailable order rate.
- Fulfillment performance.
- Inventory availability, if additional data becomes available.

Proposed success criterion:
Reduce preventable availability and fulfillment issues
during comparable high-demand periods.

Estimated feasibility: Medium.
Potential impact: Medium.

## 3. Scenario Analysis

Known historical leakage proxy: BRL 97,242.96.
Merchandise value coverage: 37.84%.

Formula:

Potential additional delivered GMV =
Known leakage proxy × reduction proportion
× delivery conversion proportion

| Scenario | Reduction | Conversion | Potential GMV (BRL) |
|---|---:|---:|---:|
| Conservative | 10% | 50% | 4,862.15 |
| Moderate | 20% | 75% | 14,586.44 |
| Optimistic | 30% | 100% | 29,172.89 |

These scenarios are hypothetical sensitivity estimates
based only on observed merchandise values.

They assume that prevented affected merchandise value
can convert into delivered sales at the stated rate.

They do not establish:
- Guaranteed recoverable revenue.
- Realized financial savings.
- Additional profit.
- Return on investment.
- Actual intervention effectiveness.

Source:
notebooks/08_scenario_analysis.ipynb

## 4. Proposed Implementation Roadmap

### First 30 days

- Establish KPI baselines and ownership.
- Investigate missing merchandise values.
- Analyze cancellation and delivery exceptions.
- Design customer retention experiments.

### Days 31–60

- Pilot operational monitoring improvements.
- Test cancellation prevention initiatives.
- Run controlled second-purchase campaigns.
- Monitor data quality and customer outcomes.

### Days 61–90 and beyond

- Evaluate pilot results where observation periods are complete.
- Compare outcomes against baselines and control groups.
- Estimate costs and incremental benefits.
- Expand only initiatives supported by evidence.

## 5. Monitoring and Governance

- Use consistent KPI definitions and observation windows.
- Report denominator and data coverage alongside rates.
- Monitor order volumes to avoid misleading percentages.
- Separate observed results from proposed targets.
- Review costs before making expansion decisions.
- Do not claim causal improvements without appropriate evidence.

## 6. Conclusion

Delivery reliability, leakage data completeness,
cancellation prevention and customer retention are
the principal recommended improvement areas.

The proposed initiatives should be validated through
prospective monitoring and controlled experiments
before business-wide implementation.