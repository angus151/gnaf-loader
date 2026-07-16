/*
  SQL Server concrete boundary-tag table creation.
  Replaces unresolved Postgres template placeholders.
*/

DROP TABLE IF EXISTS gnaf.address_principal_admin_boundaries;
CREATE TABLE gnaf.address_principal_admin_boundaries (
  gnaf_pid NVARCHAR(64) NOT NULL,
  locality_pid NVARCHAR(64) NULL,
  locality_name NVARCHAR(200) NULL,
  postcode NVARCHAR(16) NULL,
  state NVARCHAR(8) NULL,
  ce_pid NVARCHAR(64) NULL,
  ce_name NVARCHAR(200) NULL,
  lga_pid NVARCHAR(64) NULL,
  lga_name NVARCHAR(200) NULL,
  ward_pid NVARCHAR(64) NULL,
  ward_name NVARCHAR(200) NULL,
  se_lower_pid NVARCHAR(64) NULL,
  se_lower_name NVARCHAR(200) NULL,
  se_upper_pid NVARCHAR(64) NULL,
  se_upper_name NVARCHAR(200) NULL
);

DROP TABLE IF EXISTS gnaf.address_alias_admin_boundaries;
CREATE TABLE gnaf.address_alias_admin_boundaries (
  gnaf_pid NVARCHAR(64) NOT NULL,
  locality_pid NVARCHAR(64) NULL,
  locality_name NVARCHAR(200) NULL,
  postcode NVARCHAR(16) NULL,
  state NVARCHAR(8) NULL,
  ce_pid NVARCHAR(64) NULL,
  ce_name NVARCHAR(200) NULL,
  lga_pid NVARCHAR(64) NULL,
  lga_name NVARCHAR(200) NULL,
  ward_pid NVARCHAR(64) NULL,
  ward_name NVARCHAR(200) NULL,
  se_lower_pid NVARCHAR(64) NULL,
  se_lower_name NVARCHAR(200) NULL,
  se_upper_pid NVARCHAR(64) NULL,
  se_upper_name NVARCHAR(200) NULL
);
