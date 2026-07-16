if not exists (select * from sys.schemas where name = 'raw_gnaf')
    exec('create schema raw_gnaf');

IF SCHEMA_ID('admin_bdys') IS NULL
    EXEC('CREATE SCHEMA admin_bdys');
GO

IF SCHEMA_ID('raw_admin_bdys') IS NULL
    EXEC('CREATE SCHEMA raw_admin_bdys');
GO

IF SCHEMA_ID('gnaf') IS NULL
    EXEC('CREATE SCHEMA gnaf');
GO
