# 📊 Ecommerce Analytics with dbt

This project is an end-to-end analytics pipeline built with **dbt** and **DuckDB**.

It simulates a real-world ecommerce data workflow, transforming raw transactional data into analytics-ready datasets.

---

## 🚀 Project Overview

The project follows modern analytics engineering best practices:

Raw → Staging → Intermediate → Marts

### Architecture:

- **Seeds**: Raw ecommerce data (orders, customers, products)
- **Staging**: Data cleaning and standardization
- **Intermediate**: Business logic and joins
- **Marts**: Final fact and dimension tables
- **Tests**: Data quality validations
- **Docs**: Auto-generated documentation

---

## 📂 Project Structure
```
models/
├── staging/
├── intermediate/
├── marts/
seeds/
```


---

## 🛠️ Technologies

- dbt
- DuckDB
- SQL
- Git & GitHub

---

## 📈 Models

### Fact Table
- `fct_orders`: Orders metrics for analysis

### Dimension Table
- `dim_customers`: Customer attributes

---

## ✅ Data Quality

Automated tests ensure:

- No null primary keys
- Referential integrity
- Valid numeric ranges

---

## 📚 Documentation

The project includes dbt-generated documentation:

```bash
dbt docs generate
dbt docs serve
```
---
- [x] Layered architecture (staging → intermediate → marts)
- [x] Model documentation in schema.yml
- [x] Primary keys tested (unique + not_null)
- [x] dbt docs generated successfully
- [x] dbt build passes without errors

---

👩‍💻 Author

Maria Victoria Dercole

Data Scientist Student
