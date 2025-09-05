IF OBJECT_ID('gold.dim_customers', 'V') IS NOT NULL
    DROP VIEW gold.dim_customers;
GO

CREATE VIEW gold.dim_customers AS
SELECT
    ROW_NUMBER() OVER (ORDER BY cst_id) AS customer_key, -- Surrogate key
    ci.cst_id                          AS customer_id,
    ci.cst_key                         AS customer_number,
    ci.cst_firstname                   AS first_name,
    ci.cst_lastname                    AS last_name,
    la.cntry                           AS country,
    ci.cst_marital_status              AS marital_status,
    CASE 
        WHEN ci.cst_gndr != 'n/a' THEN ci.cst_gndr -- CRM is the primary source for gender
        ELSE COALESCE(ca.gen, 'n/a')  			   -- Fallback to ERP data
    END                                AS gender,
    ca.bdate                           AS birthdate,
    ci.cst_create_date                 AS create_date
FROM silver.crm_cust_info ci
LEFT JOIN silver.erp_cust_az12 ca
    ON ci.cst_key = ca.cid
LEFT JOIN silver.erp_loc_a101 la
    ON ci.cst_key = la.cid;
GO
CREATE SCHEMA gold;


IF OBJECT_ID('gold.dim_products', 'V') IS NOT NULL
    DROP VIEW gold.dim_products;
GO

CREATE VIEW gold.dim_products AS
select
ROW_NUMBER() OVER (ORDER BY pd.prd_start_dt,pd.prd_key) as product_key,
pd.prd_id as product_id,
pd.prd_key as product_number,
pd.prd_nm as product_name,
pd.cat_id as category_id,
pc.cat as category,
pc.subcat as subcategory,
pc.maintenance as maintenance,
pd.prd_cost as cost,
pd.prd_line as product_line,
pd.prd_start_dt as start_date
from silver.crm_prd_info pd
left join silver.erp_px_cat_g1v2 pc
on pd.cat_id = pc.id
WHERE pd.prd_end_dt is NULL



IF OBJECT_ID('gold.fact_sales', 'V') IS NOT NULL
    DROP VIEW gold.fact_sales;
GO

CREATE VIEW gold.fact_sales AS
select 
sd.sls_ord_num as order_number,
dp.product_number,
dc.customer_id,
sd.sls_order_dt as order_date,
sd.sls_ship_dt as shipping_date,
sd.prd_due_dt as due_date,
sd.sls_sales,
sd.sls_quantity,
sd.sls_price
from silver.crm_sales_details sd
left join gold.dim_products dp
on sd.sls_prd_key = dp.product_number
left join gold.dim_customers dc
on sd.sls_cust_id = dc.customer_id

select* from gold.fact_sales
