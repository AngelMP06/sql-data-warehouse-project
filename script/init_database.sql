/*
============================================================================
CREATE THE DATABASE AND SCHEMAS
============================================================================

Script Purpose:

This script creates a new database named 'DataWarehouse' after checking if it already exists. If the database exists, it is dropped and recreated.
Aditionally, the scripts set up three schemas within the database: 'bronze', 'silver' and 'gold'.

WARING:

Runnig this script will delete the entire 'DataWarehouse' database if it exists. Don't run it if you have important data and ensure to have backups.
*/


-- Create Database 'DataWarehouse'
-- 'GO' is a separator in SQL, use it when a statement ends with ';' and you want to run the next script.
USE master;
GO

-- Drop and recreate the database
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'DataWarehouse')
  BEGIN
    ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK INMEDIATE;
    DROP DATABASE DataWarehouse;
  END;
GO

CREATE DATABASE DataWarehouse;
GO

USE DataWarehouse;
GO

CREATE SCHEMA bronze;
GO
CREATE SCHEMA silver;
GO
CREATE SCHEMA gold;
GO
