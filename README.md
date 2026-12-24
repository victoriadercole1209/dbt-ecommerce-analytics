# 📊 Ecommerce Analytics with dbt + DuckDB

End-to-end analytics engineering project that transforms raw ecommerce transactional data into analytics-ready datasets using **dbt** and **DuckDB**.

[![dbt](https://img.shields.io/badge/dbt-FF694B?style=flat&logo=dbt&logoColor=white)](https://www.getdbt.com/)
[![DuckDB](https://img.shields.io/badge/DuckDB-FFF000?style=flat&logo=duckdb&logoColor=black)](https://duckdb.org/)
[![SQL](https://img.shields.io/badge/SQL-4479A1?style=flat&logo=mysql&logoColor=white)]()

---

## 🎯 Business Context

This project simulates the analytics layer of an ecommerce company that needs to:

- Track **order volume, revenue and average order value** over time
- Segment **customers by behavior**
- Monitor **product performance** across categories
- Ensure **data quality** before data reaches BI dashboards

The pipeline transforms raw transactional data (orders, customers, products) into analytics-ready fact and dimension tables that feed dashboards and ad-hoc analysis.

---

## ⚡ Quickstart

```bash
# 1. Clone the repo
git clone https://github.com/victoriadercole1209/dbt-ecommerce-analytics
cd dbt-ecommerce-analytics

# 2. Install dependencies
pip install -r requirements.txt

# 3. Run the pipeline
dbt seed
dbt build

# 4. (Optional) Generate and view docs
dbt docs generate
dbt docs serve
