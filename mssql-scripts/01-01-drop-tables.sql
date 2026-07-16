/*
  AUTO-GENERATED from postgres-scripts (best effort).
  Review required, especially for PostGIS spatial functions and operators.
*/


-- -- sample sql to get the table list from a schema
-- SELECT 'DROP TABLE IF EXISTS ' ||table_schema || '.' || table_name || ';'
--   FROM information_schema.tables
--   WHERE table_schema = 'admin_bdys'
--   ORDER BY table_name;


-- raw gnaf tables
DROP TABLE IF EXISTS raw_gnaf.street_locality_point;
DROP TABLE IF EXISTS raw_gnaf.primary_secondary;
DROP TABLE IF EXISTS raw_gnaf.address_site_geocode;
DROP TABLE IF EXISTS raw_gnaf.locality_alias;
DROP TABLE IF EXISTS raw_gnaf.locality_point;
--DROP TABLE IF EXISTS raw_gnaf.address_mesh_block_2011;
DROP TABLE IF EXISTS raw_gnaf.address_mesh_block_2016;
DROP TABLE IF EXISTS raw_gnaf.address_alias;
DROP TABLE IF EXISTS raw_gnaf.locality_neighbour;
DROP TABLE IF EXISTS raw_gnaf.address_default_geocode;
DROP TABLE IF EXISTS raw_gnaf.street_locality_alias;
DROP TABLE IF EXISTS raw_gnaf.address_detail;
DROP TABLE IF EXISTS raw_gnaf.mb_match_code_aut;
--DROP TABLE IF EXISTS raw_gnaf.mb_2011;
DROP TABLE IF EXISTS raw_gnaf.mb_2016;
DROP TABLE IF EXISTS raw_gnaf.street_locality_alias_type_aut;
DROP TABLE IF EXISTS raw_gnaf.locality_alias_type_aut;
DROP TABLE IF EXISTS raw_gnaf.geocode_type_aut;
DROP TABLE IF EXISTS raw_gnaf.address_alias_type_aut;
DROP TABLE IF EXISTS raw_gnaf.ps_join_type_aut;
DROP TABLE IF EXISTS raw_gnaf.geocoded_level_type_aut;
DROP TABLE IF EXISTS raw_gnaf.street_locality;
DROP TABLE IF EXISTS raw_gnaf.address_site;
DROP TABLE IF EXISTS raw_gnaf.level_type_aut;
DROP TABLE IF EXISTS raw_gnaf.flat_type_aut;
DROP TABLE IF EXISTS raw_gnaf.street_type_aut;
DROP TABLE IF EXISTS raw_gnaf.locality;
DROP TABLE IF EXISTS raw_gnaf.street_class_aut;
DROP TABLE IF EXISTS raw_gnaf.street_suffix_aut;
DROP TABLE IF EXISTS raw_gnaf.address_type_aut;
DROP TABLE IF EXISTS raw_gnaf.locality_class_aut;
DROP TABLE IF EXISTS raw_gnaf.state;
DROP TABLE IF EXISTS raw_gnaf.geocode_reliability_aut;
-- new for August 2018
DROP TABLE IF EXISTS raw_gnaf.address_feature;
DROP TABLE IF EXISTS raw_gnaf.address_change_type_aut;
-- new for August 2021
DROP TABLE IF EXISTS raw_gnaf.address_mesh_block_2021;
DROP TABLE IF EXISTS raw_gnaf.mb_2021;
DROP TABLE IF EXISTS raw_gnaf.locality_pid_linkage;
--DROP TABLE IF EXISTS raw_gnaf.locality_pid_linkage_distinct;

---- drop raw admin boundaries - bit of a who cares...
--DROP TABLE IF EXISTS raw_admin_bdys.aus_comm_electoral;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_comm_electoral_polygon;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_gccsa_2011;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_gccsa_2011_polygon;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_iare_2011;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_iare_2011_polygon;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_iloc_2011;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_iloc_2011_polygon;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_ireg_2011;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_ireg_2011_polygon;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_lga;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_lga_locality;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_lga_polygon;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_locality;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_locality_polygon;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_locality_town;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_mb_2011;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_mb_2011_polygon;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_mb_2016;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_mb_2016_polygon;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_remoteness_2011;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_remoteness_2011_polygon;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_sa1_2011;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_sa1_2011_polygon;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_sa2_2011;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_sa2_2011_polygon;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_sa3_2011;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_sa3_2011_polygon;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_sa4_2011;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_sa4_2011_polygon;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_seifa_2011;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_sos_2011;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_sos_2011_polygon;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_sosr_2011;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_sosr_2011_polygon;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_state;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_state_electoral;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_state_electoral_polygon;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_state_polygon;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_sua_2011;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_sua_2011_polygon;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_town;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_town_point;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_ucl_2011;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_ucl_2011_polygon;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_ward;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_ward_polygon;
---- new for August 2021
--DROP TABLE IF EXISTS raw_admin_bdys.aus_mb_2021;
--DROP TABLE IF EXISTS raw_admin_bdys.aus_mb_2021_polygon;

-- drop reference gnaf
DROP TABLE IF EXISTS gnaf.address_alias_lookup;
DROP TABLE IF EXISTS gnaf.address_boundary_tags;
DROP TABLE IF EXISTS gnaf.address_secondary_lookup;
DROP TABLE IF EXISTS gnaf.address_principals;
DROP TABLE IF EXISTS gnaf.address_aliases;
DROP TABLE IF EXISTS gnaf.localities;
DROP TABLE IF EXISTS gnaf.locality_aliases;
DROP TABLE IF EXISTS gnaf.locality_neighbour_lookup;
DROP TABLE IF EXISTS gnaf.streets;

-- drop reference admin boundaries
DROP TABLE IF EXISTS admin_bdys.commonwealth_electorates;
DROP TABLE IF EXISTS admin_bdys.commonwealth_electorates_analysis;
DROP TABLE IF EXISTS admin_bdys.local_government_areas;
DROP TABLE IF EXISTS admin_bdys.local_government_areas_analysis;
DROP TABLE IF EXISTS admin_bdys.local_government_wards;
DROP TABLE IF EXISTS admin_bdys.local_government_wards_analysis;
DROP TABLE IF EXISTS admin_bdys.locality_bdys;
DROP TABLE IF EXISTS admin_bdys.locality_bdys_analysis;
DROP TABLE IF EXISTS admin_bdys.postcode_bdys;
DROP TABLE IF EXISTS admin_bdys.postcode_bdys_analysis;
DROP TABLE IF EXISTS admin_bdys.state_bdys_analysis;
DROP TABLE IF EXISTS admin_bdys.state_lower_house_electorates;
DROP TABLE IF EXISTS admin_bdys.state_lower_house_electorates_analysis;
DROP TABLE IF EXISTS admin_bdys.state_upper_house_electorates;
DROP TABLE IF EXISTS admin_bdys.stateupper_house_electorates_analysis;

--DROP TABLE IF EXISTS admin_bdys.abs_2011_gccsa;
--DROP TABLE IF EXISTS admin_bdys.abs_2011_mb;
--DROP TABLE IF EXISTS admin_bdys.abs_2011_sa1;
--DROP TABLE IF EXISTS admin_bdys.abs_2011_sa2;
--DROP TABLE IF EXISTS admin_bdys.abs_2011_sa3;
--DROP TABLE IF EXISTS admin_bdys.abs_2011_sa4;

DROP TABLE IF EXISTS admin_bdys.abs_2016_gccsa;
DROP TABLE IF EXISTS admin_bdys.abs_2016_mb;
DROP TABLE IF EXISTS admin_bdys.abs_2016_sa1;
DROP TABLE IF EXISTS admin_bdys.abs_2016_sa2;
DROP TABLE IF EXISTS admin_bdys.abs_2016_sa3;
DROP TABLE IF EXISTS admin_bdys.abs_2016_sa4;

DROP TABLE IF EXISTS admin_bdys.abs_2021_gccsa;
DROP TABLE IF EXISTS admin_bdys.abs_2021_mb;
DROP TABLE IF EXISTS admin_bdys.abs_2021_sa1;
DROP TABLE IF EXISTS admin_bdys.abs_2021_sa2;
DROP TABLE IF EXISTS admin_bdys.abs_2021_sa3;
DROP TABLE IF EXISTS admin_bdys.abs_2021_sa4;
