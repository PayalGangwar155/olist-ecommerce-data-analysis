from pathlib import Path
import numpy as np
import pandas as pd
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import seaborn as sns

ROOT = Path(__file__).resolve().parents[2]
RAW, OUT, VIZ = ROOT/"dataset/raw", ROOT/"dataset/processed", ROOT/"python/visualizations"
OUT.mkdir(parents=True, exist_ok=True); VIZ.mkdir(parents=True, exist_ok=True)

def load(name, **kw):
    return pd.read_csv(RAW/f"olist_{name}_dataset.csv", **kw)

def save_chart(name):
    plt.tight_layout(); plt.savefig(VIZ/name, dpi=150); plt.close()

orders = load("orders")
for c in ["order_purchase_timestamp","order_delivered_customer_date","order_estimated_delivery_date"]:
    orders[c] = pd.to_datetime(orders[c])
customers = load("customers", dtype={"customer_zip_code_prefix": str})
items, reviews, products = load("order_items"), load("order_reviews"), load("products")
tr = pd.read_csv(RAW/"product_category_name_translation.csv", encoding="utf-8-sig")

# aggregate to one row per order BEFORE joining, so revenue is not inflated
per_order = items.groupby("order_id", as_index=False).agg(
    revenue=("price","sum"), freight=("freight_value","sum"), item_count=("order_item_id","count"))
score = reviews.groupby("order_id", as_index=False).review_score.mean()
m = (orders.merge(customers, on="customer_id", how="left", validate="many_to_one")
     .merge(per_order, on="order_id", how="left", validate="one_to_one")
     .merge(score, on="order_id", how="left", validate="one_to_one"))
assert len(m) == len(orders)
d = m[(m.order_status=="delivered") & m.revenue.notna()].copy()
d["order_date"] = d.order_purchase_timestamp.dt.date
d["month"] = d.order_purchase_timestamp.dt.to_period("M").astype(str)
d["delivery_days"] = (d.order_delivered_customer_date - d.order_purchase_timestamp).dt.total_seconds()/86400
d["is_late"] = np.where(d.order_delivered_customer_date.isna(), np.nan,
    (d.order_delivered_customer_date.dt.normalize() > d.order_estimated_delivery_date.dt.normalize()).astype(float))
d.to_csv(OUT/"orders_master.csv", index=False)

cat = (items[items.order_id.isin(d.order_id)]
       .merge(products[["product_id","product_category_name"]], on="product_id", how="left")
       .merge(tr, on="product_category_name", how="left"))
cat["category"] = cat.product_category_name_english.fillna("unknown")
cat[["order_id","order_item_id","product_id","seller_id","category","price","freight_value"]].to_csv(OUT/"order_items_enriched.csv", index=False)

# RFM
snapshot = d.order_purchase_timestamp.max() + pd.Timedelta(days=1)
rfm = d.groupby("customer_unique_id").agg(last=("order_purchase_timestamp","max"),
    frequency=("order_id","nunique"), monetary=("revenue","sum")).reset_index()
rfm["recency"] = (snapshot - rfm["last"]).dt.days
rfm["R"] = np.ceil(rfm.recency.rank(pct=True, ascending=False)*5).astype(int)
rfm["M"] = np.ceil(rfm.monetary.rank(pct=True)*5).astype(int)
rfm["F"] = rfm.frequency.clip(upper=5)   # most customers buy once, so quintiles would mislead
rfm["segment"] = np.select(
    [(rfm.F>1)&(rfm.R>=4), rfm.F>1, (rfm.R>=4)&(rfm.M>=4), rfm.R>=4, rfm.M>=4],
    ["Loyal recent","Repeat lapsing","New high value","New","High value lapsing"], "Low value lapsing")
rfm.drop(columns="last").to_csv(OUT/"rfm.csv", index=False)

# charts
d.groupby("month").revenue.sum().plot(figsize=(10,4), title="Monthly revenue (BRL)"); save_chart("monthly_revenue.png")
cat.groupby("category").price.sum().nlargest(10).sort_values().plot.barh(title="Top 10 categories"); save_chart("top_categories.png")
d.groupby("customer_state").revenue.sum().nlargest(10).plot.bar(title="Top states"); save_chart("top_states.png")
sns.barplot(data=d.dropna(subset=["is_late","review_score"]), x="is_late", y="review_score")
plt.title("Review score: on time (0) vs late (1)"); save_chart("late_vs_score.png")
rfm.segment.value_counts().sort_values().plot.barh(title="RFM segments"); save_chart("rfm_segments.png")

summary = {"delivered_orders": len(d), "revenue": round(d.revenue.sum(),2), "aov": round(d.revenue.mean(),2),
  "repeat_customer_pct": round((rfm.frequency>1).mean()*100,2), "late_pct": round(d.is_late.mean()*100,2),
  "avg_delivery_days": round(d.delivery_days.mean(),1), "avg_review": round(d.review_score.mean(),2)}
pd.Series(summary).to_csv(OUT/"kpi_summary.csv", header=["value"])
for k, v in summary.items(): print(f"{k}: {v}")