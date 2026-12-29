# Power BI Dashboard Testing Report

## Objective

Perform User Acceptance Testing (UAT) to verify dashboard
functionality, filter behaviour and KPI consistency.

## Test Results

| ID | Test | Expected behaviour | Result |
|---|---|---|---|
| T01 | Executive Overview date slicer | July 2018 KPIs match reconciliation | PASS |
| T02 | Revenue Leakage date slicer | July 2018 KPIs match reconciliation | PASS |
| T03 | Operations date slicer | July 2018 KPIs match reconciliation | PASS |
| T04 | Intelligence KPIs | Match historical customer metrics | PASS |
| T05 | Executive Overview interactions | No misleading cross-grain filtering | PASS |
| T06 | Revenue Leakage interactions | Unrelated KPIs remain unchanged | PASS |
| T07 | Operations interactions | Unrelated KPIs remain unchanged | PASS |
| T08 | Model relationships | Six intended active relationships | PASS |
| T09 | Page navigation | Buttons open corresponding pages | PASS |
| T10 | Empty data handling | Blank results without errors | PASS |
| T11 | Date range restoration | Full-period KPIs restored | PASS |
| T12 | Report saving | Final report saved successfully | PASS |
| T13 | Drill-through | Not included in approved report scope | N/A |

## Formatting Improvements

- Standardized date slicers to Between style.
- Maintained consistent visual titles and page navigation.
- Preserved the approved four-page report structure.

## Test Summary

- Total tests: 13
- Applicable tests: 12
- Passed: 12
- Failed: 0
- Not applicable: 1
- Applicable test pass rate: 100%

## Verification Evidence

- Six tests reviewed through learner-provided screenshots.
- Remaining six tests confirmed by the learner.
- KPI calculations reconciled separately in Task 41.
- Testing does not establish correctness for every possible
  filter combination or future dataset refresh.

## Conclusion

All applicable planned dashboard tests passed.
The report is ready for business insights and recommendations.