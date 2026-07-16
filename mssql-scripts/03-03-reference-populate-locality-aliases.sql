/*
  AUTO-GENERATED from postgres-scripts (best effort).
  Review required, especially for PostGIS spatial functions and operators.
*/


-- main insert
INSERT INTO gnaf.locality_aliases(locality_pid, locality_name, postcode, state, locality_alias_name, std_alias_name, unique_alias_state)
SELECT DISTINCT
  CAST(loc.locality_pid AS NVARCHAR(64)) AS locality_pid,
  CAST(loc.locality_name AS NVARCHAR(200)) AS locality_name,
  CAST(loc.postcode AS NVARCHAR(16)) AS postcode,
  CAST(loc.state AS NVARCHAR(8)) AS state,
  CAST(als.name AS NVARCHAR(200)) AS locality_alias_name,
       '' AS std_alias_name,
       'N' AS unique_alias_state
FROM raw_gnaf.locality_alias AS als
INNER JOIN gnaf.localities AS loc ON CAST(als.locality_pid AS NVARCHAR(64)) = CAST(loc.locality_pid AS NVARCHAR(64))
WHERE CAST(als.name AS NVARCHAR(200)) <> CAST(loc.locality_name AS NVARCHAR(200))
ORDER BY state,
         locality_name,
         postcode,
         locality_alias_name;


-- update alias_type -- need to update after the insert as there are duplicates caused by 2 identical alias records with different alias_types!
UPDATE als
  SET alias_type = aut.name
  FROM gnaf.locality_aliases AS als
  INNER JOIN raw_gnaf.locality_alias AS loc
    ON CAST(als.locality_pid AS NVARCHAR(64)) = CAST(loc.locality_pid AS NVARCHAR(64))
   AND CAST(als.locality_alias_name AS NVARCHAR(200)) = CAST(loc.name AS NVARCHAR(200))
  INNER JOIN raw_gnaf.locality_alias_type_aut AS aut ON loc.alias_type_code = aut.code
;


-- standardise locality names to check for uniqueness
UPDATE gnaf.locality_aliases SET std_alias_name = REPLACE(CAST(locality_alias_name AS NVARCHAR(4000)), '''','') WHERE CHARINDEX('''', CAST(locality_alias_name AS NVARCHAR(4000))) > 0;
UPDATE gnaf.locality_aliases SET std_alias_name = REPLACE(CAST(locality_alias_name AS NVARCHAR(4000)), '-','') WHERE CHARINDEX('-', CAST(locality_alias_name AS NVARCHAR(4000))) > 0;
UPDATE gnaf.locality_aliases SET std_alias_name = REPLACE(CAST(locality_alias_name AS NVARCHAR(4000)), '.','') WHERE CHARINDEX('.', CAST(locality_alias_name AS NVARCHAR(4000))) > 0;

UPDATE gnaf.locality_aliases SET std_alias_name = REPLACE(CAST(locality_alias_name AS NVARCHAR(4000)), 'ST ','SAINT ') WHERE LEFT(CAST(locality_alias_name AS NVARCHAR(4000)), 3) = 'ST ';
UPDATE gnaf.locality_aliases SET std_alias_name = REPLACE(CAST(locality_alias_name AS NVARCHAR(4000)), ' ST ',' SAINT ') WHERE CAST(locality_alias_name AS NVARCHAR(4000)) LIKE '% ST %';

UPDATE gnaf.locality_aliases SET std_alias_name = 'EAST ' + LEFT(CAST(locality_alias_name AS NVARCHAR(4000)), LEN(CAST(locality_alias_name AS NVARCHAR(4000))) - 5) WHERE RIGHT(CAST(locality_alias_name AS NVARCHAR(4000)), 5) = ' EAST';
UPDATE gnaf.locality_aliases SET std_alias_name = 'WEST ' + LEFT(CAST(locality_alias_name AS NVARCHAR(4000)), LEN(CAST(locality_alias_name AS NVARCHAR(4000))) - 5) WHERE RIGHT(CAST(locality_alias_name AS NVARCHAR(4000)), 5) = ' WEST';
UPDATE gnaf.locality_aliases SET std_alias_name = 'NORTH ' + LEFT(CAST(locality_alias_name AS NVARCHAR(4000)), LEN(CAST(locality_alias_name AS NVARCHAR(4000))) - 6) WHERE RIGHT(CAST(locality_alias_name AS NVARCHAR(4000)), 6) = ' NORTH';
UPDATE gnaf.locality_aliases SET std_alias_name = 'SOUTH ' + LEFT(CAST(locality_alias_name AS NVARCHAR(4000)), LEN(CAST(locality_alias_name AS NVARCHAR(4000))) - 6) WHERE RIGHT(CAST(locality_alias_name AS NVARCHAR(4000)), 6) = ' SOUTH';
UPDATE gnaf.locality_aliases SET std_alias_name = 'UPPER ' + LEFT(CAST(locality_alias_name AS NVARCHAR(4000)), LEN(CAST(locality_alias_name AS NVARCHAR(4000))) - 6) WHERE RIGHT(CAST(locality_alias_name AS NVARCHAR(4000)), 6) = ' UPPER';
UPDATE gnaf.locality_aliases SET std_alias_name = 'LOWER ' + LEFT(CAST(locality_alias_name AS NVARCHAR(4000)), LEN(CAST(locality_alias_name AS NVARCHAR(4000))) - 6) WHERE RIGHT(CAST(locality_alias_name AS NVARCHAR(4000)), 6) = ' LOWER';
UPDATE gnaf.locality_aliases SET std_alias_name = 'CENTRAL ' + LEFT(CAST(locality_alias_name AS NVARCHAR(4000)), LEN(CAST(locality_alias_name AS NVARCHAR(4000))) - 8) WHERE RIGHT(CAST(locality_alias_name AS NVARCHAR(4000)), 8) = ' CENTRAL';
UPDATE gnaf.locality_aliases SET std_alias_name = LEFT(CAST(locality_alias_name AS NVARCHAR(4000)), LEN(CAST(locality_alias_name AS NVARCHAR(4000))) - 5) WHERE RIGHT(CAST(locality_alias_name AS NVARCHAR(4000)), 5) = ' CITY' AND CAST(locality_alias_name AS NVARCHAR(4000)) <> 'BRISBANE CITY';

-- update the leftovers to just their name
UPDATE gnaf.locality_aliases SET std_alias_name = CAST(locality_alias_name AS NVARCHAR(4000)) WHERE CAST(std_alias_name AS NVARCHAR(4000)) = ''; -- 15213

-- set unique locality/state combination flag -- 6933 rows
UPDATE loc
	SET unique_alias_state = 'Y'
FROM gnaf.locality_aliases AS loc
INNER JOIN (
    SELECT Count(*) AS cnt
          ,CAST(std_alias_name AS NVARCHAR(4000)) AS std_alias_name
          ,CAST(state AS NVARCHAR(8)) AS state
    FROM gnaf.locality_aliases
    GROUP BY CAST(std_alias_name AS NVARCHAR(4000))
            ,CAST(state AS NVARCHAR(8))
) AS sqt2
  ON CAST(loc.std_alias_name AS NVARCHAR(4000)) = sqt2.std_alias_name
 AND CAST(loc.state AS NVARCHAR(8)) = sqt2.state
 AND sqt2.cnt = 1
;
