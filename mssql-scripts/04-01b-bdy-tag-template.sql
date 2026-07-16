/*
  SQL Server concrete boundary tagging for principal addresses.
*/

INSERT INTO gnaf.address_principal_admin_boundaries (
    gnaf_pid, locality_pid, locality_name, postcode, state,
    ce_pid, ce_name, lga_pid, lga_name, ward_pid, ward_name,
    se_lower_pid, se_lower_name, se_upper_pid, se_upper_name
)
SELECT
    CAST(p.gnaf_pid AS NVARCHAR(64)) AS gnaf_pid,
    CAST(p.locality_pid AS NVARCHAR(64)) AS locality_pid,
    CAST(p.locality_name AS NVARCHAR(200)) AS locality_name,
    CAST(p.postcode AS NVARCHAR(16)) AS postcode,
    CAST(p.state AS NVARCHAR(8)) AS state,
    CAST(ce.ce_pid AS NVARCHAR(64)) AS ce_pid,
    CAST(ce.name AS NVARCHAR(200)) AS ce_name,
    CAST(lga.lga_pid AS NVARCHAR(64)) AS lga_pid,
    CAST(lga.name AS NVARCHAR(200)) AS lga_name,
    CAST(w.ward_pid AS NVARCHAR(64)) AS ward_pid,
    CAST(w.name AS NVARCHAR(200)) AS ward_name,
    CAST(sel.se_lower_pid AS NVARCHAR(64)) AS se_lower_pid,
    CAST(sel.name AS NVARCHAR(200)) AS se_lower_name,
    CAST(seu.se_upper_pid AS NVARCHAR(64)) AS se_upper_pid,
    CAST(seu.name AS NVARCHAR(200)) AS se_upper_name
FROM gnaf.address_principals AS p
OUTER APPLY (
    SELECT TOP (1) ce_pid, name
    FROM admin_bdys.commonwealth_electorates AS b
    WHERE p.geom.STWithin(b.geom) = 1
) AS ce
OUTER APPLY (
    SELECT TOP (1) lga_pid, name
    FROM admin_bdys.local_government_areas AS b
    WHERE p.geom.STWithin(b.geom) = 1
) AS lga
OUTER APPLY (
    SELECT TOP (1) ward_pid, name
    FROM admin_bdys.local_government_wards AS b
    WHERE p.geom.STWithin(b.geom) = 1
) AS w
OUTER APPLY (
    SELECT TOP (1) se_lower_pid, name
    FROM admin_bdys.state_lower_house_electorates AS b
    WHERE p.geom.STWithin(b.geom) = 1
) AS sel
OUTER APPLY (
    SELECT TOP (1) se_upper_pid, name
    FROM admin_bdys.state_upper_house_electorates AS b
    WHERE p.geom.STWithin(b.geom) = 1
) AS seu;
