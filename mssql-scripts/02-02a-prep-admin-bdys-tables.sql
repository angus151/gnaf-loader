/*
  SQL Server compatible baseline for admin boundary prep.
  This script intentionally omits PostGIS-only transforms (ST_Buffer/ST_Dump/ST_Split/ST_Transform/etc).
  It creates the expected tables with SQL Server geometry types and simplified geometry aggregation.
*/

--------------------------------------------------------------------------------------
-- locality boundaries (simplified)
--------------------------------------------------------------------------------------

DROP TABLE IF EXISTS admin_bdys.locality_bdys;

CREATE TABLE admin_bdys.locality_bdys (
    gid INT IDENTITY(1,1) NOT NULL,
    locality_pid NVARCHAR(64) NOT NULL,
    locality_name NVARCHAR(200) NOT NULL,
    postcode NVARCHAR(16) NULL,
    state NVARCHAR(8) NOT NULL,
    locality_class NVARCHAR(100) NOT NULL,
    address_count INT NOT NULL DEFAULT 0,
    street_count INT NOT NULL DEFAULT 0,
    geom geometry NOT NULL
);

;WITH locality_source AS (
    SELECT
        loc_pid AS locality_pid,
        UPPER(loc_name) AS locality_name,
        CAST(NULL AS NVARCHAR(16)) AS postcode,
        state,
        UPPER(loc_class) AS locality_class,
        geom
    FROM raw_admin_bdys.aus_localities
    WHERE loc_class IN ('Gazetted Locality', 'District')
)
INSERT INTO admin_bdys.locality_bdys (locality_pid, locality_name, postcode, state, locality_class, geom)
SELECT
    locality_pid,
    locality_name,
    postcode,
    state,
    locality_class,
    geom.MakeValid()
FROM locality_source
WHERE geom IS NOT NULL;

ALTER TABLE admin_bdys.locality_bdys ADD CONSTRAINT locality_bdys_pk PRIMARY KEY (locality_pid);
CREATE UNIQUE INDEX locality_bdys_gid_idx ON admin_bdys.locality_bdys (gid);
CREATE INDEX locality_bdys_state_idx ON admin_bdys.locality_bdys (state);
GO

--------------------------------------------------------------------------------------
-- derived postcode boundaries (created/populated later in pipeline)
--------------------------------------------------------------------------------------

DROP TABLE IF EXISTS admin_bdys.postcode_bdys;

CREATE TABLE admin_bdys.postcode_bdys (
    gid INT IDENTITY(1,1) NOT NULL,
    postcode NVARCHAR(16) NULL,
    state NVARCHAR(8) NOT NULL,
    address_count INT NOT NULL,
    street_count INT NOT NULL,
    geom geometry NOT NULL
);
GO

--------------------------------------------------------------------------------------
-- states
--------------------------------------------------------------------------------------

DROP TABLE IF EXISTS admin_bdys.state_bdys;

SELECT
    bdy.gid,
    tab.state_pid,
    tab.state_name AS name,
    tab.st_abbrev AS state,
    bdy.geom.MakeValid() AS geom
INTO admin_bdys.state_bdys
FROM raw_admin_bdys.aus_state AS tab
INNER JOIN raw_admin_bdys.aus_state_polygon AS bdy
    ON tab.state_pid = bdy.state_pid;

ALTER TABLE admin_bdys.state_bdys ADD CONSTRAINT state_bdys_pk PRIMARY KEY (gid);
GO

--------------------------------------------------------------------------------------
-- commonwealth electoral boundaries
--------------------------------------------------------------------------------------

DROP TABLE IF EXISTS admin_bdys.commonwealth_electorates;

SELECT
    bdy.gid,
    tab.ce_pid,
    tab.name,
    tab.dt_gazetd,
    ste.st_abbrev AS state,
    tab.redistyear,
    bdy.geom.MakeValid() AS geom
INTO admin_bdys.commonwealth_electorates
FROM raw_admin_bdys.aus_comm_electoral AS tab
INNER JOIN raw_admin_bdys.aus_comm_electoral_polygon AS bdy
    ON tab.ce_pid = bdy.ce_pid
INNER JOIN raw_admin_bdys.aus_state AS ste
    ON tab.state_pid = ste.state_pid;

ALTER TABLE admin_bdys.commonwealth_electorates ADD CONSTRAINT commonwealth_electorates_pk PRIMARY KEY (gid);
GO

--------------------------------------------------------------------------------------
-- state lower house electorates
--------------------------------------------------------------------------------------

DROP TABLE IF EXISTS admin_bdys.state_lower_house_electorates;

SELECT
    bdy.gid,
    tab.se_pid AS se_lower_pid,
    tab.name,
    tab.dt_gazetd,
    tab.eff_start,
    tab.eff_end,
    aut.name AS electorate_class,
    ste.st_abbrev AS state,
    bdy.geom.MakeValid() AS geom
INTO admin_bdys.state_lower_house_electorates
FROM raw_admin_bdys.aus_state_electoral AS tab
INNER JOIN raw_admin_bdys.aus_state_electoral_polygon AS bdy
    ON tab.se_pid = bdy.se_pid
INNER JOIN raw_admin_bdys.aus_state AS ste
    ON tab.state_pid = ste.state_pid
INNER JOIN raw_admin_bdys.aus_state_electoral_class_aut AS aut
    ON tab.secl_code = aut.code
WHERE (
    tab.eff_end > DATEADD(month, 3, GETDATE())
    OR (tab.eff_start <= DATEADD(month, 3, GETDATE()) AND tab.eff_end IS NULL)
)
AND tab.secl_code <> '3';

ALTER TABLE admin_bdys.state_lower_house_electorates
    ADD CONSTRAINT state_lower_house_electorates_pk PRIMARY KEY (gid);
GO

--------------------------------------------------------------------------------------
-- state upper house electorates
--------------------------------------------------------------------------------------

DROP TABLE IF EXISTS admin_bdys.state_upper_house_electorates;

SELECT
    bdy.gid,
    tab.se_pid AS se_upper_pid,
    tab.name,
    tab.dt_gazetd,
    tab.eff_start,
    tab.eff_end,
    aut.name AS electorate_class,
    ste.st_abbrev AS state,
    bdy.geom.MakeValid() AS geom
INTO admin_bdys.state_upper_house_electorates
FROM raw_admin_bdys.aus_state_electoral AS tab
INNER JOIN raw_admin_bdys.aus_state_electoral_polygon AS bdy
    ON tab.se_pid = bdy.se_pid
INNER JOIN raw_admin_bdys.aus_state AS ste
    ON tab.state_pid = ste.state_pid
INNER JOIN raw_admin_bdys.aus_state_electoral_class_aut AS aut
    ON tab.secl_code = aut.code
WHERE (
    tab.eff_end > DATEADD(month, 3, GETDATE())
    OR (tab.eff_start <= GETDATE() AND tab.eff_end IS NULL)
)
AND tab.secl_code = '3'
AND ste.st_abbrev NOT IN ('NSW', 'SA');

ALTER TABLE admin_bdys.state_upper_house_electorates
    ADD CONSTRAINT state_upper_house_electorates_pk PRIMARY KEY (gid);
GO

--------------------------------------------------------------------------------------
-- local government areas (simplified geometry aggregation)
--------------------------------------------------------------------------------------

DROP TABLE IF EXISTS admin_bdys.local_government_areas;

SELECT
    gid,
    lga_pid,
    abb_name AS name,
    lga_name AS full_name,
    state,
    geom.MakeValid() AS geom
INTO admin_bdys.local_government_areas
FROM raw_admin_bdys.aus_lga
;

ALTER TABLE admin_bdys.local_government_areas
    ADD CONSTRAINT local_government_areas_pk PRIMARY KEY (gid);
GO

--------------------------------------------------------------------------------------
-- local government wards (simplified geometry aggregation)
--------------------------------------------------------------------------------------

DROP TABLE IF EXISTS admin_bdys.local_government_wards;

SELECT
    bdy.gid,
    bdy.ward_pid,
    bdy.lga_pid,
    bdy.ward_name AS name,
    lga.lga_name AS lga_name,
    bdy.state,
    bdy.geom.MakeValid() AS geom
INTO admin_bdys.local_government_wards
FROM raw_admin_bdys.aus_wards AS bdy
INNER JOIN raw_admin_bdys.aus_lga AS lga
    ON bdy.lga_pid = lga.lga_pid
;

ALTER TABLE admin_bdys.local_government_wards
    ADD CONSTRAINT local_government_wards_pk PRIMARY KEY (gid);
GO
