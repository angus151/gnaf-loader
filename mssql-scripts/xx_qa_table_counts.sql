/*
	SQL Server-safe QA summary for current schemas.
	Provides current row counts for `gnaf` and `admin_bdys` tables.
*/

SET NOCOUNT ON;

DECLARE @sql NVARCHAR(MAX) = N'';

SELECT @sql = @sql +
		N'SELECT ''' + s.name + N'.' + t.name + N''' AS table_name, COUNT(*) AS row_count FROM ' +
		QUOTENAME(s.name) + N'.' + QUOTENAME(t.name) + N' UNION ALL '
FROM sys.tables AS t
INNER JOIN sys.schemas AS s ON s.schema_id = t.schema_id
WHERE s.name IN (N'gnaf', N'admin_bdys');

IF LEN(@sql) > 0
BEGIN
		SET @sql = LEFT(@sql, LEN(@sql) - 10) + N' ORDER BY table_name;';
		EXEC sp_executesql @sql;
END;
