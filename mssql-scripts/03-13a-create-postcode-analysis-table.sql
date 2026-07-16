/*
  AUTO-GENERATED from postgres-scripts (best effort).
  Review required, especially for PostGIS spatial functions and operators.
*/


--------------------------------------------------------------------------------------
-- derived postcode boundaries
--------------------------------------------------------------------------------------

DROP TABLE IF EXISTS admin_bdys.postcode_bdys_analysis;
CREATE TABLE admin_bdys.postcode_bdys_analysis
(
  gid INT IDENTITY(1,1) NOT NULL,
  postcode text,
  state text NOT NULL,
  geom geometry(Polygon, {0}, 2) NOT NULL
);
-- OWNER clause removed for SQL Server: ALTER TABLE admin_bdys.postcode_bdys_analysis

INSERT INTO admin_bdys.postcode_bdys_analysis (postcode, state, geom)
SELECT postcode,
       state,
       ST_Subdivide((ST_Dump(ST_Buffer(geom, 0.0))).geom, 512)
  FROM admin_bdys.locality_bdys;

CREATE INDEX postcode_analysis_geom_idx ON admin_bdys.postcode_bdys_analysis (geom);
ALTER TABLE admin_bdys.postcode_bdys_analysis CLUSTER ON postcode_analysis_geom_idx;

-- ANALYZE removed for SQL Server;
