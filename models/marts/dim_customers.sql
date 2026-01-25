{{
    config(
        materialized='table'
    )
}}

WITH customers AS (
    SELECT DISTINCT
        customer_id,
        first_name,
        last_name,
        email,
        city
    FROM {{ ref('stg_customers') }}
)

SELECT
    customer_id,
    first_name || ' ' || last_name AS customer_name,
    email AS customer_email,
    city AS customer_city
FROM customers
