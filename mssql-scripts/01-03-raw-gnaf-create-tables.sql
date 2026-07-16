/*
  AUTO-GENERATED from postgres-scripts (best effort).
  Review required, especially for PostGIS spatial functions and operators.
*/

--
-- PostgreSQL database dump
--

-- SET statement_timeout = 0;
-- SET lock_timeout = 0;
-- SET client_encoding = 'UTF8';
-- SET standard_conforming_strings = on;
-- SET check_function_bodies = false;
-- SET client_min_messages = warning;

-- -- search_path removed for SQL Server;

-- SET default_tablespace = '';

-- SET default_with_oids = false;

--
-- Name: address_alias; Type: TABLE; Schema: public; Owner: postgres; Tablespace:
--

CREATE TABLE raw_gnaf.address_alias (
    address_alias_pid character varying(15) NOT NULL,
    date_created date NOT NULL,
    date_retired date,
    principal_pid character varying(15) NOT NULL,
    alias_pid character varying(15) NOT NULL,
    alias_type_code character varying(10) NOT NULL,
    alias_comment character varying(200)
);


-- OWNER clause removed for SQL Server: ALTER TABLE address_alias

--
-- Name: address_alias_type_aut; Type: TABLE; Schema: public; Owner: postgres; Tablespace:
--

CREATE TABLE raw_gnaf.address_alias_type_aut (
    code character varying(10) NOT NULL,
    name character varying(50) NOT NULL,
    description character varying(30)
);


-- OWNER clause removed for SQL Server: ALTER TABLE address_alias_type_aut

--
-- Name: address_default_geocode; Type: TABLE; Schema: public; Owner: postgres; Tablespace:
--

CREATE TABLE raw_gnaf.address_default_geocode (
    address_default_geocode_pid character varying(15) NOT NULL,
    date_created date NOT NULL,
    date_retired date,
    address_detail_pid character varying(15) NOT NULL,
    geocode_type_code character varying(4) NOT NULL,
    longitude numeric(11,8),
    latitude numeric(10,8)
);


-- OWNER clause removed for SQL Server: ALTER TABLE address_default_geocode

--
-- Name: address_detail; Type: TABLE; Schema: public; Owner: postgres; Tablespace:
--

CREATE TABLE raw_gnaf.address_detail (
    address_detail_pid character varying(15) NOT NULL,
    date_created date NOT NULL,
    date_last_modified date,
    date_retired date,
    building_name character varying(100),
    lot_number_prefix character varying(2),
    lot_number character varying(5),
    lot_number_suffix character varying(2),
    flat_type_code character varying(7),
    flat_number_prefix character varying(2),
    flat_number numeric(5,0),
    flat_number_suffix character varying(2),
    level_type_code character varying(4),
    level_number_prefix character varying(2),
    level_number numeric(3,0),
    level_number_suffix character varying(2),
    number_first_prefix character varying(3),
    number_first numeric(6,0),
    number_first_suffix character varying(2),
    number_last_prefix character varying(3),
    number_last numeric(6,0),
    number_last_suffix character varying(2),
    street_locality_pid character varying(15),
    location_description character varying(45),
    locality_pid character varying(15) NOT NULL,
    alias_principal character(1),
    postcode character varying(4),
    private_street character varying(75),
    legal_parcel_id character varying(20),
    confidence numeric(1,0),
    address_site_pid character varying(15) NOT NULL,
    level_geocoded_code numeric(2,0) NOT NULL,
    property_pid character varying(15),
    gnaf_property_pid character varying(15),
    primary_secondary character varying(1)
);


-- OWNER clause removed for SQL Server: ALTER TABLE address_detail

--
-- Name: address_mesh_block_2021; Type: TABLE; Schema: public; Owner: postgres; Tablespace:
--

CREATE TABLE raw_gnaf.address_mesh_block_2021 (
    address_mesh_block_2021_pid character varying(15) NOT NULL,
    date_created date NOT NULL,
    date_retired date,
    address_detail_pid character varying(15) NOT NULL,
    mb_match_code character varying(15) NOT NULL,
    mb_2021_pid character varying(15) NOT NULL
);


-- OWNER clause removed for SQL Server: ALTER TABLE address_mesh_block_2021

--
-- Name: address_mesh_block_2016; Type: TABLE; Schema: public; Owner: postgres; Tablespace:
--

CREATE TABLE raw_gnaf.address_mesh_block_2016 (
    address_mesh_block_2016_pid character varying(15) NOT NULL,
    date_created date NOT NULL,
    date_retired date,
    address_detail_pid character varying(15) NOT NULL,
    mb_match_code character varying(15) NOT NULL,
    mb_2016_pid character varying(15) NOT NULL
);


-- OWNER clause removed for SQL Server: ALTER TABLE address_mesh_block_2016

----
---- Name: address_mesh_block_2011; Type: TABLE; Schema: public; Owner: postgres; Tablespace:
----
--
--CREATE TABLE raw_gnaf.address_mesh_block_2011 (
--    address_mesh_block_2011_pid character varying(15) NOT NULL,
--    date_created date NOT NULL,
--    date_retired date,
--    address_detail_pid character varying(15) NOT NULL,
--    mb_match_code character varying(15) NOT NULL,
--    mb_2011_pid character varying(15) NOT NULL
--);
--
--
---- OWNER clause removed for SQL Server: ALTER TABLE address_mesh_block_2011

--
-- Name: address_site; Type: TABLE; Schema: public; Owner: postgres; Tablespace:
--

CREATE TABLE raw_gnaf.address_site (
    address_site_pid character varying(15) NOT NULL,
    date_created date NOT NULL,
    date_retired date,
    address_type character varying(8),
    address_site_name character varying(45)
);


-- OWNER clause removed for SQL Server: ALTER TABLE address_site

--
-- Name: address_site_geocode; Type: TABLE; Schema: public; Owner: postgres; Tablespace:
--

CREATE TABLE raw_gnaf.address_site_geocode (
    address_site_geocode_pid character varying(15) NOT NULL,
    date_created date NOT NULL,
    date_retired date,
    address_site_pid character varying(15),
    geocode_site_name character varying(46),
    geocode_site_description character varying(45),
    geocode_type_code character varying(4),
    reliability_code numeric(1,0) NOT NULL,
    boundary_extent numeric(7,0),
    planimetric_accuracy numeric(12,0),
    elevation numeric(7,0),
    longitude numeric(11,8),
    latitude numeric(10,8)
);


-- OWNER clause removed for SQL Server: ALTER TABLE address_site_geocode

--
-- Name: address_type_aut; Type: TABLE; Schema: public; Owner: postgres; Tablespace:
--

CREATE TABLE raw_gnaf.address_type_aut (
    code character varying(8) NOT NULL,
    name character varying(50) NOT NULL,
    description character varying(30)
);


-- OWNER clause removed for SQL Server: ALTER TABLE address_type_aut

--
-- Name: flat_type_aut; Type: TABLE; Schema: public; Owner: postgres; Tablespace:
--

CREATE TABLE raw_gnaf.flat_type_aut (
    code character varying(7) NOT NULL,
    name character varying(50) NOT NULL,
    description character varying(30)
);


-- OWNER clause removed for SQL Server: ALTER TABLE flat_type_aut

--
-- Name: geocode_reliability_aut; Type: TABLE; Schema: public; Owner: postgres; Tablespace:
--

CREATE TABLE raw_gnaf.geocode_reliability_aut (
    code numeric(1,0) NOT NULL,
    name character varying(50) NOT NULL,
    description character varying(100)
);


-- OWNER clause removed for SQL Server: ALTER TABLE geocode_reliability_aut

--
-- Name: geocode_type_aut; Type: TABLE; Schema: public; Owner: postgres; Tablespace:
--

CREATE TABLE raw_gnaf.geocode_type_aut (
    code character varying(4) NOT NULL,
    name character varying(50) NOT NULL,
    description character varying(250)
);


-- OWNER clause removed for SQL Server: ALTER TABLE geocode_type_aut

--
-- Name: geocoded_level_type_aut; Type: TABLE; Schema: public; Owner: postgres; Tablespace:
--

CREATE TABLE raw_gnaf.geocoded_level_type_aut (
    code numeric(2,0) NOT NULL,
    name character varying(50) NOT NULL,
    description character varying(70)
);


-- OWNER clause removed for SQL Server: ALTER TABLE geocoded_level_type_aut

--
-- Name: level_type_aut; Type: TABLE; Schema: public; Owner: postgres; Tablespace:
--

CREATE TABLE raw_gnaf.level_type_aut (
    code character varying(4) NOT NULL,
    name character varying(50) NOT NULL,
    description character varying(30)
);


-- OWNER clause removed for SQL Server: ALTER TABLE level_type_aut

--
-- Name: locality; Type: TABLE; Schema: public; Owner: postgres; Tablespace:
--

CREATE TABLE raw_gnaf.locality (
    locality_pid character varying(15) NOT NULL,
    date_created date NOT NULL,
    date_retired date,
    locality_name character varying(100) NOT NULL,
    primary_postcode character varying(4),
    locality_class_code character(1) NOT NULL,
    state_pid character varying(15) NOT NULL,
    gnaf_locality_pid character varying(15),
    gnaf_reliability_code numeric(1,0) NOT NULL
);


-- OWNER clause removed for SQL Server: ALTER TABLE locality

--
-- Name: locality_alias; Type: TABLE; Schema: public; Owner: postgres; Tablespace:
--

CREATE TABLE raw_gnaf.locality_alias (
    locality_alias_pid character varying(15) NOT NULL,
    date_created date NOT NULL,
    date_retired date,
    locality_pid character varying(15) NOT NULL,
    name character varying(100) NOT NULL,
    postcode character varying(4),
    alias_type_code character varying(10) NOT NULL,
    state_pid character varying(15) NOT NULL
);


-- OWNER clause removed for SQL Server: ALTER TABLE locality_alias

--
-- Name: locality_alias_type_aut; Type: TABLE; Schema: public; Owner: postgres; Tablespace:
--

CREATE TABLE raw_gnaf.locality_alias_type_aut (
    code character varying(10) NOT NULL,
    name character varying(50) NOT NULL,
    description character varying(100)
);


-- OWNER clause removed for SQL Server: ALTER TABLE locality_alias_type_aut

--
-- Name: locality_class_aut; Type: TABLE; Schema: public; Owner: postgres; Tablespace:
--

CREATE TABLE raw_gnaf.locality_class_aut (
    code character(1) NOT NULL,
    name character varying(50) NOT NULL,
    description character varying(200)
);


-- OWNER clause removed for SQL Server: ALTER TABLE locality_class_aut

--
-- Name: locality_neighbour; Type: TABLE; Schema: public; Owner: postgres; Tablespace:
--

CREATE TABLE raw_gnaf.locality_neighbour (
    locality_neighbour_pid character varying(15) NOT NULL,
    date_created date NOT NULL,
    date_retired date,
    locality_pid character varying(15) NOT NULL,
    neighbour_locality_pid character varying(15) NOT NULL
);


-- OWNER clause removed for SQL Server: ALTER TABLE locality_neighbour

--
-- Name: locality_point; Type: TABLE; Schema: public; Owner: postgres; Tablespace:
--

CREATE TABLE raw_gnaf.locality_point (
    locality_point_pid character varying(15) NOT NULL,
    date_created date NOT NULL,
    date_retired date,
    locality_pid character varying(15) NOT NULL,
    planimetric_accuracy numeric(12,0),
    longitude numeric(11,8),
    latitude numeric(10,8)
);


-- OWNER clause removed for SQL Server: ALTER TABLE locality_point

--
-- Name: mb_2021; Type: TABLE; Schema: public; Owner: postgres; Tablespace:
--

CREATE TABLE raw_gnaf.mb_2021 (
    mb_2021_pid character varying(15) NOT NULL,
    date_created date NOT NULL,
    date_retired date,
    mb_2021_code character varying(15) NOT NULL
);


-- OWNER clause removed for SQL Server: ALTER TABLE mb_2021


--
-- Name: mb_2016; Type: TABLE; Schema: public; Owner: postgres; Tablespace:
--

CREATE TABLE raw_gnaf.mb_2016 (
    mb_2016_pid character varying(15) NOT NULL,
    date_created date NOT NULL,
    date_retired date,
    mb_2016_code character varying(15) NOT NULL
);


-- OWNER clause removed for SQL Server: ALTER TABLE mb_2016


----
---- Name: mb_2011; Type: TABLE; Schema: public; Owner: postgres; Tablespace:
----
--
--CREATE TABLE raw_gnaf.mb_2011 (
--    mb_2011_pid character varying(15) NOT NULL,
--    date_created date NOT NULL,
--    date_retired date,
--    mb_2011_code character varying(15) NOT NULL
--);
--
--
---- OWNER clause removed for SQL Server: ALTER TABLE mb_2011

--
-- Name: mb_match_code_aut; Type: TABLE; Schema: public; Owner: postgres; Tablespace:
--

CREATE TABLE raw_gnaf.mb_match_code_aut (
    code character varying(15) NOT NULL,
    name character varying(100) NOT NULL,
    description character varying(250)
);


-- OWNER clause removed for SQL Server: ALTER TABLE mb_match_code_aut

--
-- Name: primary_secondary; Type: TABLE; Schema: public; Owner: postgres; Tablespace:
--

CREATE TABLE raw_gnaf.primary_secondary (
    primary_secondary_pid character varying(15) NOT NULL,
    primary_pid character varying(15) NOT NULL,
    secondary_pid character varying(15) NOT NULL,
    date_created date NOT NULL,
    date_retired date,
    ps_join_type_code numeric(2,0) NOT NULL,
    ps_join_comment character varying(500)
);


-- OWNER clause removed for SQL Server: ALTER TABLE primary_secondary

--
-- Name: ps_join_type_aut; Type: TABLE; Schema: public; Owner: postgres; Tablespace:
--

CREATE TABLE raw_gnaf.ps_join_type_aut (
    code numeric(2,0) NOT NULL,
    name character varying(50) NOT NULL,
    description character varying(500)
);


-- OWNER clause removed for SQL Server: ALTER TABLE ps_join_type_aut

--
-- Name: state; Type: TABLE; Schema: public; Owner: postgres; Tablespace:
--

CREATE TABLE raw_gnaf.state (
    state_pid character varying(15) NOT NULL,
    date_created date NOT NULL,
    date_retired date,
    state_name character varying(50) NOT NULL,
    state_abbreviation character varying(3) NOT NULL
);


-- OWNER clause removed for SQL Server: ALTER TABLE state

--
-- Name: street_class_aut; Type: TABLE; Schema: public; Owner: postgres; Tablespace:
--

CREATE TABLE raw_gnaf.street_class_aut (
    code character(1) NOT NULL,
    name character varying(50) NOT NULL,
    description character varying(200)
);


-- OWNER clause removed for SQL Server: ALTER TABLE street_class_aut

--
-- Name: street_locality; Type: TABLE; Schema: public; Owner: postgres; Tablespace:
--

CREATE TABLE raw_gnaf.street_locality (
    street_locality_pid character varying(15) NOT NULL,
    date_created date NOT NULL,
    date_retired date,
    street_class_code character(1) NOT NULL,
    street_name character varying(100) NOT NULL,
    street_type_code character varying(15),
    street_suffix_code character varying(15),
    locality_pid character varying(15) NOT NULL,
    gnaf_street_pid character varying(15),
    gnaf_street_confidence numeric(1,0),
    gnaf_reliability_code numeric(1,0) NOT NULL
);


-- OWNER clause removed for SQL Server: ALTER TABLE street_locality

--
-- Name: street_locality_alias; Type: TABLE; Schema: public; Owner: postgres; Tablespace:
--

CREATE TABLE raw_gnaf.street_locality_alias (
    street_locality_alias_pid character varying(15) NOT NULL,
    date_created date NOT NULL,
    date_retired date,
    street_locality_pid character varying(15) NOT NULL,
    street_name character varying(100) NOT NULL,
    street_type_code character varying(15),
    street_suffix_code character varying(15),
    alias_type_code character varying(10) NOT NULL
);


-- OWNER clause removed for SQL Server: ALTER TABLE street_locality_alias

--
-- Name: street_locality_alias_type_aut; Type: TABLE; Schema: public; Owner: postgres; Tablespace:
--

CREATE TABLE raw_gnaf.street_locality_alias_type_aut (
    code character varying(10) NOT NULL,
    name character varying(50) NOT NULL,
    description character varying(15)
);


-- OWNER clause removed for SQL Server: ALTER TABLE street_locality_alias_type_aut

--
-- Name: street_locality_point; Type: TABLE; Schema: public; Owner: postgres; Tablespace:
--

CREATE TABLE raw_gnaf.street_locality_point (
    street_locality_point_pid character varying(15) NOT NULL,
    date_created date NOT NULL,
    date_retired date,
    street_locality_pid character varying(15) NOT NULL,
    boundary_extent numeric(7,0),
    planimetric_accuracy numeric(12,0),
    longitude numeric(11,8),
    latitude numeric(10,8)
);


-- OWNER clause removed for SQL Server: ALTER TABLE street_locality_point

--
-- Name: street_suffix_aut; Type: TABLE; Schema: public; Owner: postgres; Tablespace:
--

CREATE TABLE raw_gnaf.street_suffix_aut (
    code character varying(15) NOT NULL,
    name character varying(50) NOT NULL,
    description character varying(30)
);


-- OWNER clause removed for SQL Server: ALTER TABLE street_suffix_aut

--
-- Name: street_type_aut; Type: TABLE; Schema: public; Owner: postgres; Tablespace:
--

CREATE TABLE raw_gnaf.street_type_aut (
    code character varying(15) NOT NULL,
    name character varying(50) NOT NULL,
    description character varying(15)
);


-- OWNER clause removed for SQL Server: ALTER TABLE street_type_aut

-- new for August 2018
--
-- Name: address_feature; Type: TABLE; Schema: public; Owner: postgres; Tablespace:
--

CREATE TABLE raw_gnaf.address_feature (
    address_feature_id character varying(16) NOT NULL,
    address_feature_pid character varying(16) NOT NULL,
    address_detail_pid character varying(15) NOT NULL,
    date_address_detail_created date,
    date_address_detail_retired date,
    address_change_type_code character varying(50) -- possible data issue - some values were null in the 201808 release
);


-- OWNER clause removed for SQL Server: ALTER TABLE address_feature

--
-- Name: address_change_type_aut; Type: TABLE; Schema: public; Owner: postgres; Tablespace:
--

CREATE TABLE raw_gnaf.address_change_type_aut (
    code character varying(50) NOT NULL,
    name character varying(100) NOT NULL,
    description character varying(500)
);


-- OWNER clause removed for SQL Server: ALTER TABLE address_change_type_aut



--
-- Name: address_change_type_aut; Type: TABLE; Schema: public; Owner: postgres; Tablespace:
--

CREATE TABLE raw_gnaf.locality_pid_linkage (
    ab_locality_pid character varying(15) NOT NULL,
    ab_locality_polygon_pid character varying(15) NOT NULL,
    locality_pid character varying(15) NOT NULL,
    locality_polygon_pid character varying(15) NOT NULL,
    state character varying(3)
);


-- OWNER clause removed for SQL Server: ALTER TABLE locality_pid_linkage


-- REVOKE ALL ON SCHEMA public FROM PUBLIC;
-- REVOKE ALL ON SCHEMA public FROM postgres;
-- GRANT ALL ON SCHEMA public TO postgres;
-- GRANT ALL ON SCHEMA public TO PUBLIC;
