/*
  SQL Server-safe reference indexing baseline.
  Postgres-specific ANALYZE/CLUSTER and text-based PK/FK constraints are intentionally omitted.
*/

IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'address_principals_gid_idx'
      AND object_id = OBJECT_ID('gnaf.address_principals')
)
BEGIN
    CREATE INDEX address_principals_gid_idx ON gnaf.address_principals (gid);
END;

IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'address_aliases_gid_idx'
      AND object_id = OBJECT_ID('gnaf.address_aliases')
)
BEGIN
    CREATE INDEX address_aliases_gid_idx ON gnaf.address_aliases (gid);
END;

IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'postcode_bdys_gid_idx'
      AND object_id = OBJECT_ID('admin_bdys.postcode_bdys')
)
BEGIN
    CREATE INDEX postcode_bdys_gid_idx ON admin_bdys.postcode_bdys (gid);
END;
