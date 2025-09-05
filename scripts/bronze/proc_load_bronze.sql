DROP PROCEDURE IF EXISTS bronze.load_bronze;
GO
CREATE PROCEDURE bronze.load_bronze
AS 
BEGIN
    DECLARE @start_time DATETIME, @end_time DATETIME
    SET @start_time = GETDATE();
    PRINT('======================================================');
    TRUNCATE TABLE bronze.crm_cust_info;
    BULK INSERT bronze.crm_cust_info
    FROM '/host_downloads/sql-data-warehouse-project/datasets/source_crm/cust_info.csv'
    WITH (FIRSTROW=2, FIELDTERMINATOR=',', TABLOCK);
    SET @end_time=GETDATE();
    PRINT(DATEDIFF(second,@start_time,@end_time))
    PRINT('======================================================');
    SET @start_time = GETDATE();
    TRUNCATE TABLE bronze.crm_prd_info;
    BULK INSERT bronze.crm_prd_info
    FROM '/host_downloads/sql-data-warehouse-project/datasets/source_crm/prd_info.csv'
    WITH (FIRSTROW=2, FIELDTERMINATOR=',', TABLOCK);
    SET @end_time=GETDATE();
    PRINT(DATEDIFF(millisecond,@start_time,@end_time))
    PRINT('======================================================');
    SET @start_time = GETDATE();
    TRUNCATE TABLE bronze.crm_sales_details;
    BULK INSERT bronze.crm_sales_details
    FROM '/host_downloads/sql-data-warehouse-project/datasets/source_crm/sales_details.csv'
    WITH (FIRSTROW=2, FIELDTERMINATOR=',', TABLOCK);
    SET @end_time=GETDATE();
    PRINT(DATEDIFF(millisecond,@start_time,@end_time))
    PRINT('======================================================');
    SET @start_time = GETDATE();
    TRUNCATE TABLE bronze.erp_cust_az12;
    BULK INSERT bronze.erp_cust_az12
    FROM '/host_downloads/sql-data-warehouse-project/datasets/source_erp/cust_az12.csv'
    WITH (FIRSTROW=2, FIELDTERMINATOR=',', TABLOCK);
    SET @end_time=GETDATE();
    PRINT(DATEDIFF(millisecond,@start_time,@end_time))
    PRINT('======================================================');
    SET @start_time = GETDATE();
    TRUNCATE TABLE bronze.erp_loc_a101;
    BULK INSERT bronze.erp_loc_a101
    FROM '/host_downloads/sql-data-warehouse-project/datasets/source_erp/loc_a101.csv'
    WITH (FIRSTROW=2, FIELDTERMINATOR=',', TABLOCK);
    SET @end_time=GETDATE();
    PRINT(DATEDIFF(millisecond,@start_time,@end_time))
    PRINT('======================================================');
    SET @start_time = GETDATE();
    TRUNCATE TABLE bronze.erp_px_cat_g1v2;
    BULK INSERT bronze.erp_px_cat_g1v2
    FROM '/host_downloads/sql-data-warehouse-project/datasets/source_erp/px_cat_g1v2.csv'
    WITH (FIRSTROW=2, FIELDTERMINATOR=',', TABLOCK);
    SET @end_time=GETDATE();
    PRINT(DATEDIFF(millisecond,@start_time,@end_time))
    PRINT('======================================================');

    SET @end_time=GETDATE();
    PRINT(DATEDIFF(millisecond,@start_time,@end_time))
END;
EXEC bronze.load_bronze