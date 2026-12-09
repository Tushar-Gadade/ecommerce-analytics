# KPI Definitions and Metric Contract

## General Rules

- Source: Olist Brazilian E-Commerce Dataset
- Currency: BRL (Brazilian real)
- Historical coverage: September 2016 to October 2018
- Exclude or clearly label incomplete months.
- Use distinct order_id for order counts.
- Use customer_unique_id for customer-level analysis.
- Preserve unknown values rather than treating them as zero.
- Aggregate tables to compatible grain before joining.
- Return undefined ratios as NULL or blank when
  denominators are zero or missing.

## 1. Delivered GMV

Full form: Gross Merchandise Value

Formula: SUM(item price)

Grain: Order item

Filter: Delivered orders only

Exclude: Freight charges

Application: Merchandise sales performance

Limitation: Not company net revenue or profit.

## 2. Delivered Orders

Formula: COUNT(DISTINCT order_id)

Grain: Order

Filter: Delivered orders only

Application: Order volume analysis

## 3. Average Order Value (AOV)

Formula: Delivered GMV / Distinct delivered orders

Grain: Order

Filter: Delivered orders only

Application: Average merchandise value per order

Document missing merchandise-value coverage.

## 4. Cancellation Rate

Formula: Distinct cancelled orders /
Distinct all orders * 100

Grain: Order

Application: Order cancellation performance

## 5. Unavailability Rate

Formula: Distinct unavailable orders /
Distinct all orders * 100

Grain: Order

Application: Order availability performance

## 6. Combined Affected Order Rate

Formula: Distinct cancelled or unavailable orders /
Distinct all orders * 100

Grain: Order

Application: Combined order failure analysis

## 7. Revenue Leakage Proxy

Formula: SUM(known item prices for cancelled
and unavailable orders)

Grain: Order item

Application: Identify observed affected merchandise value

Limitations:
- Exclude freight.
- Report cancelled and unavailable orders separately.
- Unknown merchandise values must remain unknown.
- Not confirmed financial loss, refunds or lost profit.

## 8. Leakage Value Coverage

Formula: Affected orders with usable merchandise values /
All affected orders * 100

Grain: Order

Application: Evaluate completeness of leakage estimates

Also report affected orders without usable item values.

The exact usable-value rule will be finalized during
data validation.

## 9. Repeat Purchase Rate

Formula: Customers with at least two distinct delivered
orders / Customers with at least one delivered order * 100

Grain: Persistent customer

Identifier: customer_unique_id

Filter: Delivered orders within the observation window

Application: Customer repeat purchase behavior

Limitation: Non-repeat customers are not confirmed churn.

## 10. Cohort Retention Rate

Formula: Cohort customers purchasing in month N /
Original cohort size * 100

Grain: Customer cohort and month offset

Cohort: Month of first observed delivered purchase

Filter: Delivered orders only

Month zero: 100 percent

Unobserved future periods: Blank

Application: Customer retention over time

## 11. Late Delivery Rate

Formula: Late delivered orders /
Delivered orders with valid actual and estimated
delivery dates * 100

Grain: Order

Late condition: Actual delivery calendar date >
Estimated delivery calendar date

Application: Logistics performance

## 12. Average Delivery Duration

Formula: AVG(actual delivery timestamp -
purchase timestamp)

Grain: Order

Unit: Days

Filter: Delivered orders with valid timestamps

Application: Delivery efficiency

Invalid or missing durations must be investigated.

## 13. Monthly GMV Growth (MoM)

Formula: (Current month delivered GMV -
Previous month delivered GMV) /
Previous month delivered GMV * 100

Grain: Calendar month

Filter: Delivered orders only

Return blank for missing or zero previous-month GMV.

Exclude or clearly label incomplete months.

Application: Sales growth analysis

## 14. Average Review Score

Formula: AVG(valid order-level review rating)

Grain: Order

Application: Customer satisfaction analysis

Missing review scores are not zero.

Multiple reviews per order require a documented
handling rule before aggregation.

## 15. RFM Customer Segmentation

RFM: Recency, Frequency, Monetary

Recency:
Days since the customer's last delivered purchase
relative to a fixed historical reference date.

Frequency:
Count of distinct delivered orders.

Monetary:
Total delivered merchandise value excluding freight.

Grain: Persistent customer

Identifier: customer_unique_id

Application: Customer segmentation and targeting

Use a fixed historical cutoff and account for tied
values when assigning scores.

## 16. Seller Cancellation Rate

Formula: Distinct cancelled seller-associated orders /
Distinct all seller-associated orders * 100

Grain: Seller

Application: Seller performance analysis

Orders without known seller attribution must remain
unattributed.

## Analytical Safeguards

- Do not directly join multiple item, payment and
  review records for order-level monetary calculations.
- Do not infer causation from observed associations.
- Preserve orders without item records.
- Use appropriate fact-table grain for dashboard filters.
- Document date ranges, exclusions and denominators.
- Validate metrics across Python, SQL and Power BI.
- Finalize unresolved data handling policies during
  their respective implementation tasks.
