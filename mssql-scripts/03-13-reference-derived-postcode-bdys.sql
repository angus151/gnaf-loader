/*
  AUTO-GENERATED from postgres-scripts (best effort).
  Review required, especially for PostGIS spatial functions and operators.
*/

INSERT INTO admin_bdys.postcode_bdys (postcode, state, address_count, street_count, geom)
SELECT postcode,
       state,
       SUM(address_count),
       SUM(street_count),
  geometry::UnionAggregate(geom).STBuffer(0.0000001).STBuffer(-0.0000001)
  FROM admin_bdys.locality_bdys
  GROUP BY postcode,
           state;

-- ANALYZE removed for SQL Server;
