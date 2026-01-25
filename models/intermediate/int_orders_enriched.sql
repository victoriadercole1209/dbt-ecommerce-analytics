WITH orders AS (

    SELECT *
    FROM {{ ref('stg_orders') }}

),

customers AS (

    SELECT *
    FROM {{ ref('stg_customers') }}

),

enriched AS (

    SELECT
        o.order_id,
        o.order_date,


        o.subtotal,
        o.discount_percent,
        o.shipping_cost,
        o.tax_amount,
        o.total_amount,

        -- Customer info
        c.customer_id,
        c.first_name,
        c.last_name,
        c.email,
        c.city,
        c.country,
        c.segment,

        -- Calculated fields
        DATE_TRUNC('month', o.order_date) AS order_month,

        CASE 
            WHEN o.total_amount > 1000 THEN 'High Value'
            WHEN o.total_amount > 500 THEN 'Medium Value'
            ELSE 'Low Value'
        END AS order_tier

    FROM orders o
    LEFT JOIN customers c 
        ON o.customer_id = c.customer_id

)

SELECT * FROM enriched
