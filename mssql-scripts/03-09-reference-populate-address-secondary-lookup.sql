/*
  AUTO-GENERATED from postgres-scripts (best effort).
  Review required, especially for PostGIS spatial functions and operators.
*/

INSERT INTO gnaf.address_secondary_lookup
SELECT ps.primary_pid, ps.secondary_pid, aut.name AS join_type
  FROM raw_gnaf.primary_secondary AS ps
  INNER JOIN raw_gnaf.ps_join_type_aut AS aut ON ps.ps_join_type_code = aut.code;

DELETE als
  FROM gnaf.address_secondary_lookup AS als
  INNER JOIN raw_gnaf.address_detail AS adr
    ON CAST(als.primary_pid AS NVARCHAR(64)) = CAST(adr.address_detail_pid AS NVARCHAR(64))
  WHERE adr.confidence = -1;

DELETE als
  FROM gnaf.address_secondary_lookup AS als
  INNER JOIN raw_gnaf.address_detail AS adr
    ON CAST(als.secondary_pid AS NVARCHAR(64)) = CAST(adr.address_detail_pid AS NVARCHAR(64))
  WHERE adr.confidence = -1;
