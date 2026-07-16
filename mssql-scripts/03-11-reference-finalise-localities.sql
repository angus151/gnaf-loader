/*
  AUTO-GENERATED from postgres-scripts (best effort).
  Review required, especially for PostGIS spatial functions and operators.
*/


-----------------------------------------------------------------------------------------------
-- convert addresses with non-boundary localities to an equivalent boundary locality
-----------------------------------------------------------------------------------------------

-- update localities "has_boundary" flag
UPDATE loc
  SET has_boundary = 'Y'
  FROM gnaf.localities AS loc
  INNER JOIN admin_bdys.locality_bdys AS bdy
    ON CAST(loc.locality_pid AS NVARCHAR(64)) = CAST(bdy.locality_pid AS NVARCHAR(64))
;

-- -- address counts by locality pid without a boundary (201511 GNAF), all have equivalent locality boundaries
-- -- 1,500207010,BENI,2830,NSW
-- -- 55,500220140,MAJURA,2609,ACT
-- -- 17,500223209,GUNGAHLIN,2914,ACT
-- -- 86,500223207,BELCONNEN,2615,ACT
-- -- 123,500220138,JERRABOMBERRA,2620,ACT

-- addresses - change locality pids from a non-boundary pid to a boundary one -- 282 records
UPDATE pnt
  SET locality_pid = bdy.locality_pid
  FROM gnaf.temp_addresses AS pnt
  INNER JOIN gnaf.localities AS loc
    ON CAST(pnt.locality_pid AS NVARCHAR(64)) = CAST(loc.locality_pid AS NVARCHAR(64))
  INNER JOIN admin_bdys.locality_bdys AS bdy
    ON pnt.geom.STWithin(bdy.geom) = 1
  WHERE loc.has_boundary = 'N';

-- -- any addresses in non-boundary localities? -- no!
-- select Count(*) as addresses, loc.locality_pid, loc.locality_name, loc.postcode, loc.state
--   from gnaf.temp_addresses AS adr,
--   gnaf.localities AS loc
--   WHERE adr.locality_pid = loc.locality_pid
--   AND loc.has_boundary = 'N'
--   group by loc.locality_pid, loc.locality_name, loc.postcode, loc.state;

-- streets - change locality pids from a non-boundary pid to a boundary one -- 224 records
UPDATE pnt
  SET locality_pid = bdy.locality_pid
  FROM gnaf.streets AS pnt
  INNER JOIN gnaf.localities AS loc
    ON CAST(pnt.locality_pid AS NVARCHAR(64)) = CAST(loc.locality_pid AS NVARCHAR(64))
  INNER JOIN admin_bdys.locality_bdys AS bdy
    ON pnt.geom.STWithin(bdy.geom) = 1
  WHERE loc.has_boundary = 'N';

-- -- any streets in non-boundary localities? -- no!
-- select Count(*) as streets, loc.locality_pid, loc.locality_name, loc.postcode, loc.state
--   from gnaf.streets AS str,
--   gnaf.localities AS loc
--   WHERE str.locality_pid = loc.locality_pid
--   AND loc.has_boundary = 'N'
--   AND str.geom IS NOT NULL
--   group by loc.locality_pid, loc.locality_name, loc.postcode, loc.state;


-----------------------------------------------------------------------------------------------
-- finalise street and address counts
-----------------------------------------------------------------------------------------------

-- localities - finalise address counts
UPDATE loc
	SET address_count = adr.cnt
  FROM gnaf.localities AS loc
  INNER JOIN (
    SELECT Count(*) AS cnt, CAST(locality_pid AS NVARCHAR(64)) AS locality_pid
      FROM gnaf.temp_addresses
      GROUP BY CAST(locality_pid AS NVARCHAR(64))
  ) AS adr
    ON CAST(loc.locality_pid AS NVARCHAR(64)) = adr.locality_pid
;

-- localities - finalise street counts
UPDATE loc
	SET street_count = str.cnt
  FROM gnaf.localities AS loc
  INNER JOIN (
    SELECT Count(*) AS cnt, CAST(locality_pid AS NVARCHAR(64)) AS locality_pid
      FROM gnaf.streets
      GROUP BY CAST(locality_pid AS NVARCHAR(64))
  ) AS str
    ON CAST(loc.locality_pid AS NVARCHAR(64)) = str.locality_pid
;

-- streets - finalise address counts -- 15138 rows updated
UPDATE str
	SET address_count = adr.cnt
  FROM gnaf.streets AS str
  INNER JOIN (
    SELECT Count(*) AS cnt, CAST(street_locality_pid AS NVARCHAR(64)) AS street_locality_pid
      FROM gnaf.temp_addresses
      GROUP BY CAST(street_locality_pid AS NVARCHAR(64))
  ) AS adr
    ON CAST(str.street_locality_pid AS NVARCHAR(64)) = adr.street_locality_pid
;


-----------------------------------------------------------------------------------------------
-- finalise postcodes assigned to localities, streets and addresses
-----------------------------------------------------------------------------------------------

-- assign postcodes to localities using address postcodes
-- create address count table by locality and postcode
DROP TABLE IF EXISTS #temp_locality_postcode;
SELECT Count(*) as address_count,
       CAST(locality_pid AS NVARCHAR(64)) AS locality_pid,
       CAST(postcode AS NVARCHAR(16)) AS postcode
  INTO #temp_locality_postcode
  FROM gnaf.temp_addresses
  WHERE reliability < 4
  GROUP BY CAST(locality_pid AS NVARCHAR(64)), CAST(postcode AS NVARCHAR(16));

-- update address postcodes in localities
UPDATE loc
  SET postcode = loc_pc.postcode
  FROM gnaf.localities AS loc
  INNER JOIN (
    SELECT MAX(address_count) AS max_address_count, locality_pid FROM #temp_locality_postcode GROUP BY locality_pid
  ) AS sqt
    ON CAST(loc.locality_pid AS NVARCHAR(64)) = CAST(sqt.locality_pid AS NVARCHAR(64))
  INNER JOIN #temp_locality_postcode AS loc_pc
    ON CAST(sqt.locality_pid AS NVARCHAR(64)) = CAST(loc_pc.locality_pid AS NVARCHAR(64))
   AND sqt.max_address_count = loc_pc.address_count
  WHERE (loc.postcode IS NULL OR CAST(loc.postcode AS NVARCHAR(16)) = '9999' OR CAST(loc.postcode AS NVARCHAR(16)) = '9998');

DROP TABLE #temp_locality_postcode;


-- streets - reassign locality name, postcode and state
UPDATE str
	SET locality_name = loc.locality_name,
	    postcode = loc.postcode,
      state = loc.state
  FROM gnaf.streets AS str
  INNER JOIN gnaf.localities AS loc
    ON CAST(str.locality_pid AS NVARCHAR(64)) = CAST(loc.locality_pid AS NVARCHAR(64));


-- addresses - update geocode reliability for district locality geocodes -- 146 records
UPDATE adr
	SET reliability = loc.reliability
	FROM gnaf.temp_addresses AS adr
	INNER JOIN gnaf.localities AS loc
    ON CAST(adr.locality_pid AS NVARCHAR(64)) = CAST(loc.locality_pid AS NVARCHAR(64))
  WHERE CAST(adr.geocode_type AS NVARCHAR(32)) = 'LOCALITY'
  AND loc.reliability = 6;


-----------------------------------------------------------------------------------------------
-- update locality boundaries
-----------------------------------------------------------------------------------------------

-- get postcodes and street & address counts from gnaf localities table
UPDATE bdy
  SET postcode = loc.postcode,
      address_count = loc.address_count,
      street_count = loc.street_count
  FROM admin_bdys.locality_bdys AS bdy
  INNER JOIN gnaf.localities AS loc
    ON CAST(bdy.locality_pid AS NVARCHAR(64)) = CAST(loc.locality_pid AS NVARCHAR(64));

-----------------------------------------------------------------------------------------------
-- clean up
-----------------------------------------------------------------------------------------------

-- -- delete gnaf locality records with no lat/long and no addresses - these also aren't gazetted and have no boundary - i.e. they're close to useless (and can be misleading duplicates, so goodbye!) -- 531 rows
-- DELETE FROM gnaf.localities WHERE geom IS NULL AND address_count = 0 AND street_count = 0 AND has_boundary = 'N';

---------------------------------------------------------------------------------------------------------
-- update stats, add an index & primary key for integrity and to speed up creation of addresses table
---------------------------------------------------------------------------------------------------------

-- ANALYZE removed for SQL Server;

ALTER TABLE gnaf.localities ALTER COLUMN locality_pid NVARCHAR(64) NOT NULL;
ALTER TABLE gnaf.localities ADD CONSTRAINT localities_pkey PRIMARY KEY(locality_pid);

CREATE UNIQUE INDEX localities_gid_idx ON gnaf.localities (gid);

