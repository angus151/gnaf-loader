/*
  AUTO-GENERATED from postgres-scripts (best effort).
  Review required, especially for PostGIS spatial functions and operators.
*/


DROP TABLE IF EXISTS admin_bdys.{0}_analysis;
CREATE TABLE admin_bdys.{0}_analysis (
  gid INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
  {1} text NOT NULL,
  name text NOT NULL,
  state text NOT NULL,
  geom geometry(Polygon, {2}, 2) NOT NULL
);
-- OWNER clause removed for SQL Server: ALTER TABLE admin_bdys.{0}_analysis

INSERT INTO admin_bdys.{0}_analysis ({1}, name, state, geom)
SELECT {1},
       name,
       state, 
       ST_Subdivide((ST_Dump(ST_Buffer(geom, 0.0))).geom, 512)
  FROM admin_bdys.{0};

CREATE INDEX {0}_analysis_geom_idx ON admin_bdys.{0}_analysis (geom);
ALTER TABLE admin_bdys.{0}_analysis CLUSTER ON {0}_analysis_geom_idx;

-- ANALYZE removed for SQL Server;
