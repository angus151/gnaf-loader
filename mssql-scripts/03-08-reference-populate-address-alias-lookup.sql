/*
  AUTO-GENERATED from postgres-scripts (best effort).
  Review required, especially for PostGIS spatial functions and operators.
*/

INSERT INTO gnaf.address_alias_lookup
SELECT aa.principal_pid, aa.alias_pid, aut.name AS join_type
  FROM raw_gnaf.address_alias AS aa
  INNER JOIN gnaf.temp_addresses AS adr ON CAST(aa.alias_pid AS NVARCHAR(64)) = CAST(adr.gnaf_pid AS NVARCHAR(64))
  INNER JOIN gnaf.temp_addresses AS adr2 ON CAST(aa.principal_pid AS NVARCHAR(64)) = CAST(adr2.gnaf_pid AS NVARCHAR(64))
  INNER JOIN raw_gnaf.address_alias_type_aut AS aut ON aa.alias_type_code = aut.code
  WHERE CAST(adr2.alias_principal AS NVARCHAR(1)) = 'P'; -- GNAF 2015-11, there are 23 aliases that are listed as principals in the raw_gnaf.address_alias - these need to be excluded
