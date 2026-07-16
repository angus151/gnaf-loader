/*
  AUTO-GENERATED from postgres-scripts (best effort).
  Review required, especially for PostGIS spatial functions and operators.
*/


--
-- Name: address_alias_pk; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace:
--

ALTER TABLE raw_gnaf.address_alias
    ADD CONSTRAINT address_alias_pk PRIMARY KEY (address_alias_pid);


--
-- Name: address_alias_type_aut_pk; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace:
--

ALTER TABLE raw_gnaf.address_alias_type_aut
    ADD CONSTRAINT address_alias_type_aut_pk PRIMARY KEY (code);


--
-- Name: address_default_geocode_pk; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace:
--

ALTER TABLE raw_gnaf.address_default_geocode
    ADD CONSTRAINT address_default_geocode_pk PRIMARY KEY (address_default_geocode_pid);


--
-- Name: address_detail_pk; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace:
--

ALTER TABLE raw_gnaf.address_detail
    ADD CONSTRAINT address_detail_pk PRIMARY KEY (address_detail_pid);


--
-- Name: address_mesh_block_2021_pk; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace:
--

ALTER TABLE raw_gnaf.address_mesh_block_2021
    ADD CONSTRAINT address_mesh_block_2021_pk PRIMARY KEY (address_mesh_block_2021_pid);


--
-- Name: address_mesh_block_2016_pk; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace:
--

ALTER TABLE raw_gnaf.address_mesh_block_2016
    ADD CONSTRAINT address_mesh_block_2016_pk PRIMARY KEY (address_mesh_block_2016_pid);


--
-- Name: address_site_geocode_pk; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace:
--

ALTER TABLE raw_gnaf.address_site_geocode
    ADD CONSTRAINT address_site_geocode_pk PRIMARY KEY (address_site_geocode_pid);


--
-- Name: address_site_pk; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace:
--

ALTER TABLE raw_gnaf.address_site
    ADD CONSTRAINT address_site_pk PRIMARY KEY (address_site_pid);


--
-- Name: address_type_aut_pk; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace:
--

ALTER TABLE raw_gnaf.address_type_aut
    ADD CONSTRAINT address_type_aut_pk PRIMARY KEY (code);


--
-- Name: flat_type_aut_pk; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace:
--

ALTER TABLE raw_gnaf.flat_type_aut
    ADD CONSTRAINT flat_type_aut_pk PRIMARY KEY (code);


--
-- Name: geocode_reliability_aut_pk; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace:
--

ALTER TABLE raw_gnaf.geocode_reliability_aut
    ADD CONSTRAINT geocode_reliability_aut_pk PRIMARY KEY (code);


--
-- Name: geocode_type_aut_pk; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace:
--

ALTER TABLE raw_gnaf.geocode_type_aut
    ADD CONSTRAINT geocode_type_aut_pk PRIMARY KEY (code);


--
-- Name: geocoded_level_type_aut_pk; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace:
--

ALTER TABLE raw_gnaf.geocoded_level_type_aut
    ADD CONSTRAINT geocoded_level_type_aut_pk PRIMARY KEY (code);


--
-- Name: level_type_aut_pk; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace:
--

ALTER TABLE raw_gnaf.level_type_aut
    ADD CONSTRAINT level_type_aut_pk PRIMARY KEY (code);


--
-- Name: locality_alias_pk; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace:
--

ALTER TABLE raw_gnaf.locality_alias
    ADD CONSTRAINT locality_alias_pk PRIMARY KEY (locality_alias_pid);


--
-- Name: locality_alias_type_aut_pk; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace:
--

ALTER TABLE raw_gnaf.locality_alias_type_aut
    ADD CONSTRAINT locality_alias_type_aut_pk PRIMARY KEY (code);


--
-- Name: locality_class_aut_pk; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace:
--

ALTER TABLE raw_gnaf.locality_class_aut
    ADD CONSTRAINT locality_class_aut_pk PRIMARY KEY (code);


--
-- Name: locality_neighbour_pk; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace:
--

ALTER TABLE raw_gnaf.locality_neighbour
    ADD CONSTRAINT locality_neighbour_pk PRIMARY KEY (locality_neighbour_pid);


--
-- Name: locality_pk; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace:
--

ALTER TABLE raw_gnaf.locality
    ADD CONSTRAINT locality_pk PRIMARY KEY (locality_pid);


--
-- Name: locality_point_pk; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace:
--

ALTER TABLE raw_gnaf.locality_point
    ADD CONSTRAINT locality_point_pk PRIMARY KEY (locality_point_pid);


--
-- Name: mb_2021_pk; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace:
--

ALTER TABLE raw_gnaf.mb_2021
    ADD CONSTRAINT mb_2021_pk PRIMARY KEY (mb_2021_pid);


--
-- Name: mb_2016_pk; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace:
--

ALTER TABLE raw_gnaf.mb_2016
    ADD CONSTRAINT mb_2016_pk PRIMARY KEY (mb_2016_pid);


--
-- Name: mb_match_code_aut_pk; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace:
--

ALTER TABLE raw_gnaf.mb_match_code_aut
    ADD CONSTRAINT mb_match_code_aut_pk PRIMARY KEY (code);


--
-- Name: primary_secondary_pk; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace:
--

ALTER TABLE raw_gnaf.primary_secondary
    ADD CONSTRAINT primary_secondary_pk PRIMARY KEY (primary_secondary_pid);


--
-- Name: ps_join_type_aut_pk; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace:
--

ALTER TABLE raw_gnaf.ps_join_type_aut
    ADD CONSTRAINT ps_join_type_aut_pk PRIMARY KEY (code);


--
-- Name: state_pk; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace:
--

ALTER TABLE raw_gnaf.state
    ADD CONSTRAINT state_pk PRIMARY KEY (state_pid);


--
-- Name: street_class_aut_pk; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace:
--

ALTER TABLE raw_gnaf.street_class_aut
    ADD CONSTRAINT street_class_aut_pk PRIMARY KEY (code);


--
-- Name: street_locality_alias_pk; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace:
--

ALTER TABLE raw_gnaf.street_locality_alias
    ADD CONSTRAINT street_locality_alias_pk PRIMARY KEY (street_locality_alias_pid);


--
-- Name: street_locality_alias_type__pk; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace:
--

ALTER TABLE raw_gnaf.street_locality_alias_type_aut
    ADD CONSTRAINT street_locality_alias_type__pk PRIMARY KEY (code);


--
-- Name: street_locality_pk; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace:
--

ALTER TABLE raw_gnaf.street_locality
    ADD CONSTRAINT street_locality_pk PRIMARY KEY (street_locality_pid);


--
-- Name: street_locality_point_pk; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace:
--

ALTER TABLE raw_gnaf.street_locality_point
    ADD CONSTRAINT street_locality_point_pk PRIMARY KEY (street_locality_point_pid);


--
-- Name: street_suffix_aut_pk; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace:
--

ALTER TABLE raw_gnaf.street_suffix_aut
    ADD CONSTRAINT street_suffix_aut_pk PRIMARY KEY (code);


--
-- Name: street_type_aut_pk; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace:
--

ALTER TABLE raw_gnaf.street_type_aut
    ADD CONSTRAINT street_type_aut_pk PRIMARY KEY (code);


--
-- Name: address_feature_pk; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace:
--

ALTER TABLE raw_gnaf.address_feature
    ADD CONSTRAINT address_feature_pk PRIMARY KEY (address_feature_id);


--
-- Name: address_change_type_aut_pk; Type: CONSTRAINT; Schema: public; Owner: postgres; Tablespace:
--

ALTER TABLE raw_gnaf.address_change_type_aut
    ADD CONSTRAINT address_change_type_aut_pk PRIMARY KEY (code);


--
-- Name: address_alias_fk1; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.address_alias
    ADD CONSTRAINT address_alias_fk1 FOREIGN KEY (alias_pid) REFERENCES raw_gnaf.address_detail(address_detail_pid);


--
-- Name: address_alias_fk2; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.address_alias
    ADD CONSTRAINT address_alias_fk2 FOREIGN KEY (alias_type_code) REFERENCES raw_gnaf.address_alias_type_aut(code);


--
-- Name: address_alias_fk3; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.address_alias
    ADD CONSTRAINT address_alias_fk3 FOREIGN KEY (principal_pid) REFERENCES raw_gnaf.address_detail(address_detail_pid);


--
-- Name: address_default_geocode_fk1; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.address_default_geocode
    ADD CONSTRAINT address_default_geocode_fk1 FOREIGN KEY (address_detail_pid) REFERENCES raw_gnaf.address_detail(address_detail_pid);


--
-- Name: address_default_geocode_fk2; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.address_default_geocode
    ADD CONSTRAINT address_default_geocode_fk2 FOREIGN KEY (geocode_type_code) REFERENCES raw_gnaf.geocode_type_aut(code);


--
-- Name: address_detail_fk1; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.address_detail
    ADD CONSTRAINT address_detail_fk1 FOREIGN KEY (address_site_pid) REFERENCES raw_gnaf.address_site(address_site_pid);


--
-- Name: address_detail_fk2; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.address_detail
    ADD CONSTRAINT address_detail_fk2 FOREIGN KEY (flat_type_code) REFERENCES raw_gnaf.flat_type_aut(code);


--
-- Name: address_detail_fk3; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.address_detail
    ADD CONSTRAINT address_detail_fk3 FOREIGN KEY (level_geocoded_code) REFERENCES raw_gnaf.geocoded_level_type_aut(code);


--
-- Name: address_detail_fk4; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.address_detail
    ADD CONSTRAINT address_detail_fk4 FOREIGN KEY (level_type_code) REFERENCES raw_gnaf.level_type_aut(code);


--
-- Name: address_detail_fk5; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.address_detail
    ADD CONSTRAINT address_detail_fk5 FOREIGN KEY (locality_pid) REFERENCES raw_gnaf.locality(locality_pid);


--
-- Name: address_detail_fk6; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.address_detail
    ADD CONSTRAINT address_detail_fk6 FOREIGN KEY (street_locality_pid) REFERENCES raw_gnaf.street_locality(street_locality_pid);


--
-- Name: address_mesh_block_2021_fk1; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.address_mesh_block_2021
    ADD CONSTRAINT address_mesh_block_2021_fk1 FOREIGN KEY (address_detail_pid) REFERENCES raw_gnaf.address_detail(address_detail_pid);


--
-- Name: address_mesh_block_2021_fk2; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.address_mesh_block_2021
    ADD CONSTRAINT address_mesh_block_2021_fk2 FOREIGN KEY (mb_2021_pid) REFERENCES raw_gnaf.mb_2021(mb_2021_pid);


--
-- Name: address_mesh_block_2021_fk3; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.address_mesh_block_2021
    ADD CONSTRAINT address_mesh_block_2021_fk3 FOREIGN KEY (mb_match_code) REFERENCES raw_gnaf.mb_match_code_aut(code);


--
-- Name: address_mesh_block_2016_fk1; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.address_mesh_block_2016
    ADD CONSTRAINT address_mesh_block_2016_fk1 FOREIGN KEY (address_detail_pid) REFERENCES raw_gnaf.address_detail(address_detail_pid);


--
-- Name: address_mesh_block_2016_fk2; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.address_mesh_block_2016
    ADD CONSTRAINT address_mesh_block_2016_fk2 FOREIGN KEY (mb_2016_pid) REFERENCES raw_gnaf.mb_2016(mb_2016_pid);


--
-- Name: address_mesh_block_2016_fk3; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.address_mesh_block_2016
    ADD CONSTRAINT address_mesh_block_2016_fk3 FOREIGN KEY (mb_match_code) REFERENCES raw_gnaf.mb_match_code_aut(code);


--
-- Name: address_site_fk1; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.address_site
    ADD CONSTRAINT address_site_fk1 FOREIGN KEY (address_type) REFERENCES raw_gnaf.address_type_aut(code);


--
-- Name: address_site_geocode_fk1; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.address_site_geocode
    ADD CONSTRAINT address_site_geocode_fk1 FOREIGN KEY (address_site_pid) REFERENCES raw_gnaf.address_site(address_site_pid);


--
-- Name: address_site_geocode_fk2; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.address_site_geocode
    ADD CONSTRAINT address_site_geocode_fk2 FOREIGN KEY (geocode_type_code) REFERENCES raw_gnaf.geocode_type_aut(code);


--
-- Name: address_site_geocode_fk3; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.address_site_geocode
    ADD CONSTRAINT address_site_geocode_fk3 FOREIGN KEY (reliability_code) REFERENCES raw_gnaf.geocode_reliability_aut(code);


--
-- Name: locality_alias_fk1; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.locality_alias
    ADD CONSTRAINT locality_alias_fk1 FOREIGN KEY (alias_type_code) REFERENCES raw_gnaf.locality_alias_type_aut(code);


--
-- Name: locality_alias_fk2; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.locality_alias
    ADD CONSTRAINT locality_alias_fk2 FOREIGN KEY (locality_pid) REFERENCES raw_gnaf.locality(locality_pid);


--
-- Name: locality_fk1; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.locality
    ADD CONSTRAINT locality_fk1 FOREIGN KEY (gnaf_reliability_code) REFERENCES raw_gnaf.geocode_reliability_aut(code);


--
-- Name: locality_fk2; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.locality
    ADD CONSTRAINT locality_fk2 FOREIGN KEY (locality_class_code) REFERENCES raw_gnaf.locality_class_aut(code);


--
-- Name: locality_fk3; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.locality
    ADD CONSTRAINT locality_fk3 FOREIGN KEY (state_pid) REFERENCES raw_gnaf.state(state_pid);


--
-- Name: locality_neighbour_fk1; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.locality_neighbour
    ADD CONSTRAINT locality_neighbour_fk1 FOREIGN KEY (locality_pid) REFERENCES raw_gnaf.locality(locality_pid);


--
-- Name: locality_neighbour_fk2; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.locality_neighbour
    ADD CONSTRAINT locality_neighbour_fk2 FOREIGN KEY (neighbour_locality_pid) REFERENCES raw_gnaf.locality(locality_pid);


--
-- Name: locality_point_fk1; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.locality_point
    ADD CONSTRAINT locality_point_fk1 FOREIGN KEY (locality_pid) REFERENCES raw_gnaf.locality(locality_pid);


--
-- Name: primary_secondary_fk1; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.primary_secondary
    ADD CONSTRAINT primary_secondary_fk1 FOREIGN KEY (primary_pid) REFERENCES raw_gnaf.address_detail(address_detail_pid);


--
-- Name: primary_secondary_fk2; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.primary_secondary
    ADD CONSTRAINT primary_secondary_fk2 FOREIGN KEY (ps_join_type_code) REFERENCES raw_gnaf.ps_join_type_aut(code);


--
-- Name: primary_secondary_fk3; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.primary_secondary
    ADD CONSTRAINT primary_secondary_fk3 FOREIGN KEY (secondary_pid) REFERENCES raw_gnaf.address_detail(address_detail_pid);


--
-- Name: street_locality_alias_fk1; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.street_locality_alias
    ADD CONSTRAINT street_locality_alias_fk1 FOREIGN KEY (alias_type_code) REFERENCES raw_gnaf.street_locality_alias_type_aut(code);


--
-- Name: street_locality_alias_fk2; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.street_locality_alias
    ADD CONSTRAINT street_locality_alias_fk2 FOREIGN KEY (street_locality_pid) REFERENCES raw_gnaf.street_locality(street_locality_pid);


--
-- Name: street_locality_alias_fk3; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.street_locality_alias
    ADD CONSTRAINT street_locality_alias_fk3 FOREIGN KEY (street_suffix_code) REFERENCES raw_gnaf.street_suffix_aut(code);


--
-- Name: street_locality_alias_fk4; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.street_locality_alias
    ADD CONSTRAINT street_locality_alias_fk4 FOREIGN KEY (street_type_code) REFERENCES raw_gnaf.street_type_aut(code);


--
-- Name: street_locality_fk1; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.street_locality
    ADD CONSTRAINT street_locality_fk1 FOREIGN KEY (gnaf_reliability_code) REFERENCES raw_gnaf.geocode_reliability_aut(code);


--
-- Name: street_locality_fk2; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.street_locality
    ADD CONSTRAINT street_locality_fk2 FOREIGN KEY (locality_pid) REFERENCES raw_gnaf.locality(locality_pid);


--
-- Name: street_locality_fk3; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.street_locality
    ADD CONSTRAINT street_locality_fk3 FOREIGN KEY (street_class_code) REFERENCES raw_gnaf.street_class_aut(code);


--
-- Name: street_locality_fk4; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.street_locality
    ADD CONSTRAINT street_locality_fk4 FOREIGN KEY (street_suffix_code) REFERENCES raw_gnaf.street_suffix_aut(code);


--
-- Name: street_locality_fk5; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.street_locality
    ADD CONSTRAINT street_locality_fk5 FOREIGN KEY (street_type_code) REFERENCES raw_gnaf.street_type_aut(code);


--
-- Name: street_locality_point_fk1; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.street_locality_point
    ADD CONSTRAINT street_locality_point_fk1 FOREIGN KEY (street_locality_pid) REFERENCES raw_gnaf.street_locality(street_locality_pid);


--
-- Name: address_alias_fk1; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.address_feature
    ADD CONSTRAINT address_feature_fk1 FOREIGN KEY (address_detail_pid) REFERENCES raw_gnaf.address_detail(address_detail_pid);


--
-- Name: address_feature_fk2; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE raw_gnaf.address_feature
    ADD CONSTRAINT address_feature_fk2 FOREIGN KEY (address_change_type_code) REFERENCES raw_gnaf.address_change_type_aut(code);
