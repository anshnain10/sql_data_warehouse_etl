DROP PROCEDURE IF EXISTS silver.load_silver;
GO
CREATE or ALTER PROCEDURE silver.load_silver
AS 
BEGIN
    DECLARE @start_time DATETIME, @end_time DATETIME
    SET @start_time = GETDATE();
    PRINT('======================================================');
    INSERT into silver.crm_cust_info(
    cst_id, 
    cst_key, 
    cst_firstname,
    cst_lastname,
    cst_marital_status,
    cst_gndr,
    cst_create_date
    )
    select 
    cst_id, 
    cst_key, 
    TRIM(cst_firstname) as cst_firstname, 
    TRIM(cst_lastname) as cst_lastname,
    CASE WHEN (UPPER(TRIM(cst_marital_status))) = 'S' THEN 'Single'
        WHEN (UPPER(TRIM(cst_marital_status))) = 'M' THEN 'Married'
        ELSE 'n/a'
    END cst_marital_status,
    CASE WHEN (UPPER(TRIM(cst_gndr))) = 'F' THEN 'Female'
        WHEN (UPPER(TRIM(cst_gndr))) = 'M' THEN 'Male'
        ELSE 'n/a'
    END cst_gndr,
    cst_create_date
    from(
    select*, ROW_NUMBER() OVER (PARTITION by cst_id ORDER by cst_create_date desc) as flag_last
    from bronze.crm_cust_info
    where cst_id is not NULL) as t
    where t.flag_last=1;
    SET @end_time=GETDATE();
    PRINT(DATEDIFF(second,@start_time,@end_time))
    PRINT('======================================================');
    SET @start_time = GETDATE();
    TRUNCATE TABLE silver.crm_prd_info;

    Insert into silver.crm_prd_info(
        prd_id ,
        cat_id ,
        prd_key ,
        prd_nm ,
        prd_cost,
        prd_line ,
        prd_start_dt ,
        prd_end_dt 
    )

    Select 
    prd_id,
    REPLACE(SUBSTRING(prd_key,1,5),'-','_') as cat_id,
    SUBSTRING(prd_key,7,LEN(prd_key)) as prd_key,
    prd_nm,
    ISNULL(prd_cost,0) as prd_cost,
    CASE UPPER(TRIM(prd_line))
        WHEN 'R' THEN 'Road'
        WHEN 'M' THEN 'Mountain'
        WHEN 'T' THEN 'Touring'
        WHEN 'S' THEN 'Other Sales'
        ELSE 'n/a'
    END as prd_line,
    CAST(prd_start_dt as DATE) as prd_start_dt ,
    CAST(
        DATEADD(day,-1,
        LEAD(prd_start_dt) OVER(PARTITION BY prd_key ORDER BY prd_start_dt))
        as DATE ) as prd_end_dt
    from bronze.crm_prd_info
    SET @end_time=GETDATE();
    PRINT(DATEDIFF(millisecond,@start_time,@end_time))
    PRINT('======================================================');
    SET @start_time = GETDATE();
    TRUNCATE TABLE silver.crm_sales_details;
    Insert into silver.crm_sales_details(
    sls_ord_num,
    sls_prd_key,
    sls_cust_id,
    sls_order_dt,
    sls_ship_dt,
    prd_due_dt,
    sls_sales,
    sls_quantity,
    sls_price
    )
    SELECT sls_ord_num,
    sls_prd_key,
    sls_cust_id,
    CASE 
        WHEN LEN(sls_order_dt) != 8 OR (sls_order_dt) = 0 THEN NULL
        ELSE CAST(CAST(sls_order_dt as NVARCHAR) as DATE)
    END as sls_order_dt,
    CASE 
        WHEN LEN(sls_ship_dt) != 8 OR (sls_ship_dt) = 0 THEN NULL
        ELSE CAST(CAST(sls_ship_dt as NVARCHAR) as DATE)
    END as sls_ship_dt,
    CASE 
        WHEN LEN(prd_due_dt) != 8 OR (prd_due_dt) = 0 THEN NULL
        ELSE CAST(CAST(prd_due_dt as NVARCHAR) as DATE)
    END as prd_due_dt,
    CASE 
        WHEN sls_sales is null or sls_sales <=0 or sls_sales!=sls_quantity*ABS(sls_price) THEN sls_quantity*ABS(sls_price)
        ELSE sls_sales
    END as sls_sales,
    sls_quantity,
    CASE
        WHEN sls_price is NULL or sls_price <=0 THEN sls_sales/NULLIF(sls_quantity,0)
        ELSE sls_price
    END as sls_price
    from bronze.crm_sales_details;
    SET @end_time=GETDATE();
    PRINT(DATEDIFF(millisecond,@start_time,@end_time))
    PRINT('======================================================');
    SET @start_time = GETDATE();
    TRUNCATE TABLE silver.erp_cust_az12;
    INSERT into silver.erp_cust_az12(CID,BDATE,GEN)
    Select 
    CASE WHEN CID LIKE 'NAS%' THEN SUBSTRING(CID,4, LEN(CID))
        ELSE CID
    END as CID,
    CASE WHEN BDATE > GETDATE() THEN NULL
        ELSE BDATE
    END as BDATE,
    CASE 
            WHEN UPPER(TRIM(GEN)) IN ('M','MALE') THEN 'Male'
            WHEN UPPER(TRIM(GEN)) IN ('F','FEMALE') THEN 'Female'
            WHEN UPPER(TRIM(GEN)) is NULL or UPPER(TRIM(GEN)) = '' THEN 'n/a'
            ELSE GEN
    END AS GEN
    from bronze.erp_cust_az12
    where GEN ='M'; 
    SET @end_time=GETDATE();
    PRINT(DATEDIFF(millisecond,@start_time,@end_time))
    PRINT('======================================================');
    SET @start_time = GETDATE();
    TRUNCATE TABLE silver.erp_loc_a101;
    Insert into silver.erp_loc_a101(CID, CNTRY)
    select 
    REPLACE(CID,'-','') as CID,
    CASE 
        WHEN TRIM(CNTRY) = 'DE' THEN 'Germany'
        WHEN TRIM(CNTRY) IN ('US','USA') THEN 'United States'
        WHEN TRIM(CNTRY) is NULL or TRIM(CNTRY)= '' THEN 'n/a'
        ELSE CNTRY
    END AS CNTRY
    from bronze.erp_loc_a101;
    SET @end_time=GETDATE();
    PRINT(DATEDIFF(millisecond,@start_time,@end_time))
    PRINT('======================================================');
    SET @start_time = GETDATE();
    TRUNCATE TABLE silver.erp_px_cat_g1v2;
    insert into silver.erp_px_cat_g1v2(ID, CAT, SUBCAT, MAINTENANCE)
    select id, cat, subcat, maintenance from bronze.erp_px_cat_g1v2;
    SET @end_time=GETDATE();
    PRINT(DATEDIFF(millisecond,@start_time,@end_time))
    PRINT('======================================================');

    SET @end_time=GETDATE();
    PRINT(DATEDIFF(millisecond,@start_time,@end_time))
END;
EXEC silver.load_silver