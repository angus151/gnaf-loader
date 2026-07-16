/*
  AUTO-GENERATED from postgres-scripts (best effort).
  Review required, especially for PostGIS spatial functions and operators.
*/

-- workaround for missing default coordinates - old issue
with missing as (
    select address_detail_pid
    from raw_gnaf.address_default_geocode
    where latitude is null or longitude is null
), site as (
    select adr.address_detail_pid,
           adr.address_site_pid
    from raw_gnaf.address_detail as adr
    inner join missing on adr.address_detail_pid = missing.address_detail_pid
), coords as (
    select site.address_detail_pid,
           geo.latitude,
           geo.longitude
    from raw_gnaf.address_site_geocode as geo
    inner join site on geo.address_site_pid = site.address_site_pid
    where geocode_type_code = 'PAPS'
)
update def
    set latitude = coords.latitude,
        longitude = coords.longitude
from raw_gnaf.address_default_geocode as def
inner join coords on def.address_detail_pid = coords.address_detail_pid
;
