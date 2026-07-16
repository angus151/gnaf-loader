/*
  AUTO-GENERATED from postgres-scripts (best effort).
  Review required, especially for PostGIS spatial functions and operators.
*/


--------------------------------------------------------------------------------------
-- ABS census 2021 - meshblocks
--------------------------------------------------------------------------------------

DROP TABLE IF EXISTS admin_bdys.abs_2021_mb;
SELECT tab.gid,
       mb_21ppid,
       tab.dt_create,
       mb_21pid,
       mb21_code,
       mb_cat,
       chng_flag,
       chng_label,
       sa1_21pid,
       sa1_21code,
       sa2_21code,
       sa2_21name,
       sa3_21code,
       sa3_21name,
       sa4_21code,
       sa4_21name,
       gcc_21code,
       gcc_21name,
       ste.st_abbrev AS state,
       area_sqm,
       mb21_dwell,
       mb21_pop,
       loci21_uri,
       geom
INTO admin_bdys.abs_2021_mb
  FROM raw_admin_bdys.aus_mb_2021 AS tab
  INNER JOIN raw_admin_bdys.aus_state AS ste ON tab.state_pid = ste.state_pid;

ALTER TABLE admin_bdys.abs_2021_mb ADD CONSTRAINT abs_2021_mb_pk PRIMARY KEY (gid);


-- # ---------------------------------------------------------------------------------
-- ABS census 2021 - statistical area 1's
--------------------------------------------------------------------------------------

DROP TABLE IF EXISTS admin_bdys.abs_2021_sa1;
SELECT tab.gid,
       sa1_21ppid,
       tab.dt_create,
       sa1_21pid,
       sa1_21code,
       chng_flag,
       chng_label,
       sa2_21pid,
       sa2_21code,
       sa2_21name,
       sa3_21code,
       sa3_21name,
       sa4_21code,
       sa4_21name,
       gcc_21code,
       gcc_21name,
       ste.st_abbrev AS state,
       area_sqm,
       loci21_uri,
       geom
INTO admin_bdys.abs_2021_sa1
  FROM raw_admin_bdys.aus_sa1_2021 AS tab
  INNER JOIN raw_admin_bdys.aus_state AS ste ON tab.state_pid = ste.state_pid;

ALTER TABLE admin_bdys.abs_2021_sa1 ADD CONSTRAINT abs_2021_sa1_pk PRIMARY KEY (gid);


-- # ---------------------------------------------------------------------------------
-- ABS census 2021 - statistical area 2's
--------------------------------------------------------------------------------------

DROP TABLE IF EXISTS admin_bdys.abs_2021_sa2;
SELECT tab.gid,
       sa2_21ppid,
       tab.dt_create,
       sa2_21pid,
       sa2_21code,
       sa2_21name,
       chng_flag,
       chng_label,
       sa3_21pid,
       sa3_21code,
       sa3_21name,
       sa4_21code,
       sa4_21name,
       gcc_21code,
       gcc_21name,
       ste.st_abbrev AS state,
       area_sqm,
       loci21_uri,
       geom
INTO admin_bdys.abs_2021_sa2
  FROM raw_admin_bdys.aus_sa2_2021 AS tab
  INNER JOIN raw_admin_bdys.aus_state AS ste ON tab.state_pid = ste.state_pid;

ALTER TABLE admin_bdys.abs_2021_sa2 ADD CONSTRAINT abs_2021_sa2_pk PRIMARY KEY (gid);


-- # ---------------------------------------------------------------------------------
-- ABS census 2021 - statistical area 3's
--------------------------------------------------------------------------------------

DROP TABLE IF EXISTS admin_bdys.abs_2021_sa3;
SELECT tab.gid,
       sa3_21ppid,
       tab.dt_create,
       sa3_21pid,
       sa3_21code,
       sa3_21name,
       chng_flag,
       chng_label,
       sa4_21pid,
       sa4_21code,
       sa4_21name,
       gcc_21code,
       gcc_21name,
       ste.st_abbrev AS state,
       area_sqm,
       loci21_uri,
       geom
INTO admin_bdys.abs_2021_sa3
  FROM raw_admin_bdys.aus_sa3_2021 AS tab
  INNER JOIN raw_admin_bdys.aus_state AS ste ON tab.state_pid = ste.state_pid;

ALTER TABLE admin_bdys.abs_2021_sa3 ADD CONSTRAINT abs_2021_sa3_pk PRIMARY KEY (gid);


-- # ---------------------------------------------------------------------------------
-- ABS census 2021 - statistical area 4's
--------------------------------------------------------------------------------------

DROP TABLE IF EXISTS admin_bdys.abs_2021_sa4;
SELECT tab.gid,
       sa4_21ppid,
       tab.dt_create,
       sa4_21pid,
       sa4_21code,
       sa4_21name,
       chng_flag,
       chng_label,
       gcc_21pid,
       gcc_21code,
       gcc_21name,
       ste.st_abbrev AS state,
       area_sqm,
       loci21_uri,
       geom
INTO admin_bdys.abs_2021_sa4
  FROM raw_admin_bdys.aus_sa4_2021 AS tab
  INNER JOIN raw_admin_bdys.aus_state AS ste ON tab.state_pid = ste.state_pid;

ALTER TABLE admin_bdys.abs_2021_sa4 ADD CONSTRAINT abs_2021_sa4_pk PRIMARY KEY (gid);


-- # ---------------------------------------------------------------------------------
-- ABS census 2021 - greater capital city statistical areas
--------------------------------------------------------------------------------------

DROP TABLE IF EXISTS admin_bdys.abs_2021_gccsa;
SELECT tab.gid,
       gcc_21ppid,
       tab.dt_create,
       gcc_21pid,
       gcc_21code,
       gcc_21name,
       chng_flag,
       chng_label,
       ste.st_abbrev AS state,
       area_sqm,
       loci21_uri,
       geom
INTO admin_bdys.abs_2021_gccsa
  FROM raw_admin_bdys.aus_gccsa_2021 AS tab
  INNER JOIN raw_admin_bdys.aus_state AS ste ON tab.state_pid = ste.state_pid;

ALTER TABLE admin_bdys.abs_2021_gccsa ADD CONSTRAINT abs_2021_gccsa_pk PRIMARY KEY (gid);
