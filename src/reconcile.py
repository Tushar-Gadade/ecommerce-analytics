from pathlib import Path

import pandas as pd


ROOT = Path(__file__).resolve().parents[1]

orders = pd.read_csv(
    ROOT / "data" / "processed" / "order_fact.csv",
    parse_dates=["order_purchase_timestamp"]
)


def reconcile(df, scope):

    delivered = df[df["order_status"].eq("delivered")]
    cancelled = df[df["order_status"].eq("canceled")]
    unavailable = df[df["order_status"].eq("unavailable")]

    affected = df[
        df["order_status"].isin(["canceled", "unavailable"])
    ]

    frequency = delivered.groupby(
        "customer_unique_id"
    )["order_id"].nunique()

    eligible = delivered[
        delivered["valid_late_delivery"]
        .astype("string").str.lower().eq("true")
    ]

    late = eligible[
        eligible["is_late"]
        .astype("string").str.lower().eq("true")
    ]

    duration = delivered[
        delivered["valid_delivery_duration"]
        .astype("string").str.lower().eq("true")
    ]

    delivered_orders = delivered["order_id"].nunique()
    delivered_gmv = delivered["merchandise_value"].sum()
    repeat_customers = frequency.ge(2).sum()

    known_value = affected["merchandise_value"].notna().sum()

    return {
        "scope": scope,
        "total_orders": len(df),
        "delivered_orders": delivered_orders,
        "delivered_gmv": delivered_gmv,
        "aov": delivered_gmv / delivered_orders,
        "delivered_customers": len(frequency),
        "repeat_customers": repeat_customers,
        "repeat_rate_pct": repeat_customers / len(frequency) * 100,
        "cancelled_orders": len(cancelled),
        "unavailable_orders": len(unavailable),
        "known_value_orders": known_value,
        "leakage_proxy": affected["merchandise_value"].sum(),
        "value_coverage_pct": known_value / len(affected) * 100,
        "eligible_orders": len(eligible),
        "late_orders": len(late),
        "late_rate_pct": len(late) / len(eligible) * 100,
        "avg_delivery_days": duration["delivery_duration_days"].mean(),
        "avg_freight": delivered["total_freight"].mean(),
        "avg_review_score": delivered["order_review_score"].mean()
    }


july = orders[
    orders["order_purchase_timestamp"].ge("2018-07-01")
    & orders["order_purchase_timestamp"].lt("2018-08-01")
]

results = pd.DataFrame([
    reconcile(orders, "All"),
    reconcile(july, "2018-07")
]).round(2)

print(results.set_index("scope").T)