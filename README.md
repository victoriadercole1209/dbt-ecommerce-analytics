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
```

> Requires Python 3.9+ and dbt-duckdb. The DuckDB database is created automatically from the seeds.

---

## 🏗️ Architecture

```
Raw → Staging → Intermediate → Marts
```

| Layer | Purpose |
|---|---|
| **Seeds** | Raw ecommerce data (orders, customers, products) |
| **Staging** | Data cleaning and standardization |
| **Intermediate** | Business logic and joins |
| **Marts** | Final fact and dimension tables |
| **Tests** | Data quality validations |
| **Docs** | Auto-generated documentation |

### Project Structure

```
models/
├── staging/
├── intermediate/
└── marts/
seeds/
tests/
macros/
snapshots/
```

---

## 📈 Models

### Staging
| Model | Description |
|---|---|
| `stg_orders` | Cleaned and standardized order records |
| `stg_customers` | Cleaned customer records |
| `stg_products` | Cleaned product catalog |

### Intermediate
| Model | Description |
|---|---|
| `int_orders_enriched` | Orders joined with customer and product attributes |

### Marts
| Model | Description |
|---|---|
| `fct_orders` | Fact table with order-level metrics (revenue, quantity, status) |
| `dim_customers` | Customer dimension with segmentation attributes |

---

## ✅ Data Quality Tests

| Test | Model | Column |
|---|---|---|
| `unique` + `not_null` | `fct_orders` | `order_id` |
| `not_null` | `fct_orders` | `customer_id` |
| `relationships` | `fct_orders` | `customer_id` → `dim_customers.customer_id` |
| `accepted_values` | `fct_orders` | `status` |
| `expression_is_true` | `fct_orders` | `revenue >= 0` |

All tests pass with `dbt build`.

---

## 📸 Lineage

![dbt lineage](docs/lineage.png)

---

## 🛠️ Tech Stack

- **dbt** — transformation and modeling
- **DuckDB** — local analytical database
- **SQL** — business logic
- **Git & GitHub** — version control

---

## 📚 Documentation

The project includes dbt-generated documentation:

```bash
dbt docs generate
dbt docs serve
```

---

## 👩‍💻 Author

**Maria Victoria D'Ercole**  
Data Science Student @ UNSAM | Latin America & Canada P&A Intern at JPMorganChase  
[LinkedIn](https://www.linkedin.com/in/maria-victoria-dercole) • [GitHub](https://github.com/victoriadercole1209)
