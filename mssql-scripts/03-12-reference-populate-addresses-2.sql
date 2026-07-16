/*
  AUTO-GENERATED from postgres-scripts (best effort).
  Review required, especially for PostGIS spatial functions and operators.
*/


-- principals insert
INSERT INTO gnaf.address_principals(
            gnaf_pid, street_locality_pid, locality_pid, alias_principal,
            primary_secondary, building_name, lot_number, flat_number, level_number,
            number_first, number_last, street_name, street_type, street_suffix, address,
            locality_name, postcode, state, locality_postcode, confidence,
            legal_parcel_id, mb_2016_code, mb_2021_code, latitude, longitude, geocode_type, reliability,
            geom)
SELECT adr.gnaf_pid,
       adr.street_locality_pid,
       adr.locality_pid,
--       adr.old_locality_pid,
       adr.alias_principal,
       adr.primary_secondary,
       adr.building_name,
       adr.lot_number,
       adr.flat_number,
       adr.level_number,
       adr.number_first,
       adr.number_last,
       adr.street_name,
       adr.street_type,
       adr.street_suffix,
       CONCAT(
         CASE WHEN adr.flat_number IS NOT NULL THEN CAST(adr.flat_number AS NVARCHAR(200)) + ', ' ELSE '' END,
         CASE WHEN adr.level_number IS NOT NULL THEN CAST(adr.level_number AS NVARCHAR(200)) + ', ' ELSE '' END,
         CASE WHEN adr.number_first IS NOT NULL
           THEN CAST(adr.number_first AS NVARCHAR(200)) + CASE WHEN adr.number_last IS NOT NULL THEN '-' + CAST(adr.number_last AS NVARCHAR(200)) + ' ' ELSE ' ' END
           ELSE CASE WHEN adr.lot_number IS NOT NULL THEN 'LOT ' + CAST(adr.lot_number AS NVARCHAR(200)) + ' ' ELSE '' END
         END,
         CAST(adr.street_name AS NVARCHAR(4000)),
         CASE WHEN adr.street_type IS NOT NULL THEN ' ' + CAST(adr.street_type AS NVARCHAR(200)) ELSE '' END,
         CASE WHEN adr.street_suffix IS NOT NULL THEN ' ' + CAST(adr.street_suffix AS NVARCHAR(200)) ELSE '' END
       ) AS address,
       loc.locality_name,
       adr.postcode,
       loc.state,
       loc.postcode AS locality_postcode,
       adr.confidence,
       adr.legal_parcel_id,
--       adr.mb_2011_code,
       adr.mb_2016_code,
       adr.mb_2021_code,
       adr.latitude,
       adr.longitude,
       adr.geocode_type,
       CASE
         WHEN CAST(adr.geocode_type AS NVARCHAR(32)) = 'LOCALITY' THEN loc.reliability
         ELSE adr.reliability
       END AS reliability,
       adr.geom
  FROM gnaf.temp_addresses AS adr
  INNER JOIN gnaf.localities AS loc ON CAST(adr.locality_pid AS NVARCHAR(64)) = CAST(loc.locality_pid AS NVARCHAR(64))
  WHERE CAST(adr.alias_principal AS NVARCHAR(1)) = 'P';


-- aliases insert
INSERT INTO gnaf.address_aliases(
            gnaf_pid, street_locality_pid, locality_pid, alias_principal,
            primary_secondary, building_name, lot_number, flat_number, level_number,
            number_first, number_last, street_name, street_type, street_suffix, address,
            locality_name, postcode, state, locality_postcode, confidence,
            legal_parcel_id, mb_2016_code, mb_2021_code, latitude, longitude, geocode_type, reliability,
            geom)
SELECT adr.gnaf_pid,
       adr.street_locality_pid,
       adr.locality_pid,
--       adr.old_locality_pid,
       adr.alias_principal,
       adr.primary_secondary,
       adr.building_name,
       adr.lot_number,
       adr.flat_number,
       adr.level_number,
       adr.number_first,
       adr.number_last,
       adr.street_name,
       adr.street_type,
       adr.street_suffix,
       CONCAT(
         CASE WHEN adr.flat_number IS NOT NULL THEN CAST(adr.flat_number AS NVARCHAR(200)) + ', ' ELSE '' END,
         CASE WHEN adr.level_number IS NOT NULL THEN CAST(adr.level_number AS NVARCHAR(200)) + ', ' ELSE '' END,
         CASE WHEN adr.number_first IS NOT NULL
           THEN CAST(adr.number_first AS NVARCHAR(200)) + CASE WHEN adr.number_last IS NOT NULL THEN '-' + CAST(adr.number_last AS NVARCHAR(200)) + ' ' ELSE ' ' END
           ELSE CASE WHEN adr.lot_number IS NOT NULL THEN 'LOT ' + CAST(adr.lot_number AS NVARCHAR(200)) + ' ' ELSE '' END
         END,
         CAST(adr.street_name AS NVARCHAR(4000)),
         CASE WHEN adr.street_type IS NOT NULL THEN ' ' + CAST(adr.street_type AS NVARCHAR(200)) ELSE '' END,
         CASE WHEN adr.street_suffix IS NOT NULL THEN ' ' + CAST(adr.street_suffix AS NVARCHAR(200)) ELSE '' END
       ) AS address,
       loc.locality_name,
       adr.postcode,
       loc.state,
       loc.postcode AS locality_postcode,
       adr.confidence,
       adr.legal_parcel_id,
--       adr.mb_2011_code,
       adr.mb_2016_code,
       adr.mb_2021_code,
       adr.latitude,
       adr.longitude,
       adr.geocode_type,
       CASE
         WHEN CAST(adr.geocode_type AS NVARCHAR(32)) = 'LOCALITY' THEN loc.reliability
         ELSE adr.reliability
       END AS reliability,
       adr.geom
  FROM gnaf.temp_addresses AS adr
  INNER JOIN gnaf.localities AS loc ON CAST(adr.locality_pid AS NVARCHAR(64)) = CAST(loc.locality_pid AS NVARCHAR(64))
  WHERE CAST(adr.alias_principal AS NVARCHAR(1)) = 'A';
