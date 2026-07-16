/*
  AUTO-GENERATED from postgres-scripts (best effort).
  Review required, especially for PostGIS spatial functions and operators.
*/

INSERT INTO gnaf.locality_neighbour_lookup
SELECT distinct locality_pid, neighbour_locality_pid
  FROM raw_gnaf.locality_neighbour
  WHERE locality_pid <> neighbour_locality_pid;