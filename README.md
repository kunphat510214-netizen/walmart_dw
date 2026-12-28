# 🛒 Walmart Sales Data Warehouse & Analytics Dashboard

โปรเจกต์ Data Engineering แบบ End-to-End สำหรับจำลองการสร้าง **Data Warehouse (Star Schema)** จากข้อมูลยอดขาย Walmart โดยใช้ **DuckDB** และ **dbt** พร้อม **Data Quality Tests** และหน้า **Executive Dashboard** แบบโต้ตอบได้ด้วย **Streamlit & Plotly**

---

## 🛠️ Tech Stack

| Component | Technology |
| :--- | :--- |
| **Language** | Python 3.12 |
| **Data Warehouse** | DuckDB (`walmart.duckdb`) |
| **Data Transformation** | dbt (`dbt-duckdb`) |
| **Dashboard & Visualization** | Streamlit, Plotly, Pandas |

---

## 🏗️ Data Architecture (Star Schema)

ข้อมูลถูกแปลงผ่าน 2 เลเยอร์หลัก:
1. **Staging Layer (`staging`)**
   * `stg_walmart_raw` *(View)* — ทำความสะอาดและเตรียมข้อมูลดิบจาก Walmart Sales dataset
2. **Warehouse Layer (`warehouse`)** — ออกแบบตามหลัก **Star Schema**
   * **Fact Table:**
     * `fact_sales` — เก็บตัวชี้วัดทางการขาย เช่น `sales`, `profit`, `order_quantity`, `unit_price`, `discount`, `shipping_cost` และเชื่อม Foreign Key ไปยัง Dimension ทั้งหมด
   * **Dimension Tables:**
     * `dim_date` — มิติเวลา (ใช้แบบ *Role-Playing Dimension* สำหรับ `order_date_key` และ `ship_date_key`)
     * `dim_product` — ข้อมูลสินค้า หมวดหมู่ และ `product_base_margin`
     * `dim_customer` — ข้อมูลลูกค้าและกลุ่มลูกค้า (`customer_segment`)
     * `dim_location` — ข้อมูลภูมิภาค รัฐ เมือง และรหัสไปรษณีย์
     * `dim_shipping` — รูปแบบการจัดส่ง (`ship_mode`) และความสำคัญของออเดอร์ (`order_priority`)

---

## ✅ Data Quality Testing (`dbt test`)

กำหนดการทดสอบคุณภาพข้อมูลใน `models/warehouse/schema.yml` ทั้งหมด **26 tests (PASS 26/26)**:
* **`unique` & `not_null`** — ตรวจสอบ Primary / Surrogate Keys ของทุกตาราง `dim_*` และ `row_id` ใน `fact_sales`
* **`relationships`** — ตรวจสอบ *Referential Integrity* เพื่อให้แน่ใจว่า Foreign Key ทุกตัวใน `fact_sales` มีตัวตนอยู่จริงในตาราง Dimension ทั้ง 5 ตาราง

---

## 📊 Dashboard Features (`app.py`)

* **KPI Summary Cards:** Total Sales, Total Profit (พร้อม Profit Margin %), Total Orders (พร้อม AOV), Total Quantity, และ Shipping Cost
* **Interactive Sidebar Filters:** กรองข้อมูลตาม ปี (Year), ภูมิภาค (Region), หมวดหมู่สินค้า (Category), และกลุ่มลูกค้า (Segment)
* **3 Analysis Tabs:**
  1. **ภาพรวมยอดขาย & กำไร:** แนวโน้มรายเดือน (Sales vs Profit), ยอดขายแยกตาม Category และสัดส่วน Customer Segment
  2. **สินค้า & ลูกค้า:** ยอดขายและกำไรราย Sub-Category, Top 10 สินค้าขายดี และเปรียบเทียบยอดขายกับค่าจัดส่งตาม Ship Mode
  3. **ภูมิภาค & ตารางข้อมูล:** ยอดขายแยกตาม Region, Top 10 รัฐที่มียอดขายสูงสุด, ตาราง Preview และปุ่มดาวน์โหลดข้อมูลที่กรองแล้วเป็น CSV

---

## 📁 Project Structure

```text
walmart_dw/
├── models/
│   ├── staging/
│   │   └── stg_walmart_raw.sql
│   └── warehouse/
│       ├── dim_customer.sql
│       ├── dim_date.sql
│       ├── dim_location.sql
│       ├── dim_product.sql
│       ├── dim_shipping.sql
│       ├── fact_sales.sql
│       └── schema.yml
├── app.py                  # Streamlit + Plotly Dashboard
├── dbt_project.yml         # dbt project configuration
├── requirements.txt        # Python dependencies
├── .gitignore
└── README.md
```

---

## 🚀 How to Run Locally

```bash
# 1. สร้างและเปิดใช้งาน Virtual Environment
python -m venv .venv
# Windows (PowerShell):
.venv\Scripts\Activate.ps1

# 2. ติดตั้งไลบรารีที่จำเป็น
python -m pip install -r requirements.txt

# 3. สร้างต
