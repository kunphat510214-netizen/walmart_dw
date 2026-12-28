import streamlit as st
import duckdb
import pandas as pd

st.set_page_config(page_title="Walmart Sales Dashboard", layout="wide")
st.title("Walmart Sales Data Warehouse Dashboard")

# เชื่อมต่อ DuckDB แบบ read-only
@st.cache_resource
def get_connection():
    return duckdb.connect("walmart.duckdb", read_only=True)

con = get_connection()

# ดึงข้อมูลจาก Star Schema
query = """
select
    d.year,
    d.month,
    d.quarter,
    p.product_category,
    p.product_sub_category,
    c.customer_segment,
    l.region,
    l.state,
    f.sales,
    f.profit,
    f.order_quantity
from warehouse.fact_sales f
join warehouse.dim_date d on f.order_date_key = d.date_key
join warehouse.dim_product p on f.product_key = p.product_key
join warehouse.dim_customer c on f.customer_key = c.customer_key
join warehouse.dim_location l on f.location_key = l.location_key
"""
df = con.execute(query).df()

# Sidebar Filter
st.sidebar.header("Filters")
selected_years = st.sidebar.multiselect(
    "Year", sorted(df["year"].unique()), default=sorted(df["year"].unique())
)
selected_regions = st.sidebar.multiselect(
    "Region", sorted(df["region"].unique()), default=sorted(df["region"].unique())
)
selected_categories = st.sidebar.multiselect(
    "Category", sorted(df["product_category"].unique()), default=sorted(df["product_category"].unique())
)

filtered_df = df[
    df["year"].isin(selected_years)
    & df["region"].isin(selected_regions)
    & df["product_category"].isin(selected_categories)
]

# KPI Metrics
col1, col2, col3, col4 = st.columns(4)
col1.metric("Total Sales", f"${filtered_df['sales'].sum():,.2f}")
col2.metric("Total Profit", f"${filtered_df['profit'].sum():,.2f}")
col3.metric("Total Quantity", f"{filtered_df['order_quantity'].sum():,}")
col4.metric("Total Rows", f"{len(filtered_df):,}")

st.divider()

# Charts
c1, c2 = st.columns(2)

with c1:
    st.subheader("Sales by Category")
    cat_sales = filtered_df.groupby("product_category")["sales"].sum().sort_values(ascending=False)
    st.bar_chart(cat_sales)

with c2:
    st.subheader("Sales by Region")
    reg_sales = filtered_df.groupby("region")["sales"].sum().sort_values(ascending=False)
    st.bar_chart(reg_sales)

st.subheader("Monthly Sales Trend")
monthly_sales = (
    filtered_df.groupby(["year", "month"])["sales"]
    .sum()
    .reset_index()
)
monthly_sales["year_month"] = (
    monthly_sales["year"].astype(str) + "-" + monthly_sales["month"].astype(str).str.zfill(2)
)
st.line_chart(monthly_sales.set_index("year_month")["sales"])

# Raw Preview Table
with st.expander("Preview Filtered Data"):
    st.dataframe(filtered_df.head(100))
