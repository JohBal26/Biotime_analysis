USE ROLE ACCOUNTADMIN;
USE WAREHOUSE BIOTIME_WH;
USE DATABASE BIOTIME;
USE SCHEMA RAW;

LIST @BIOTIME.INGEST.MARIADB_STAGE/reference/;
LIST @BIOTIME.INGEST.MARIADB_STAGE/rawdata/;

SELECT COUNT(*)
FROM BIOTIME.RAW.ALLRAWDATA;


-- Biodiversity measurement types
WITH measurement_types AS (
    SELECT
        CASE
            WHEN ABUNDANCE IS NOT NULL
                AND BIOMASS IS NOT NULL
                THEN 'Abundance and biomass'

            WHEN ABUNDANCE IS NOT NULL
                THEN 'Abundance only'

            WHEN BIOMASS IS NOT NULL
                THEN 'Biomass only'

            ELSE 'Neither'
        END AS MEASUREMENT_TYPE
    FROM ALLRAWDATA
)

SELECT
    MEASUREMENT_TYPE,
    COUNT(*) AS OBSERVATIONS,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS PERCENTAGE
FROM measurement_types
GROUP BY MEASUREMENT_TYPE
ORDER BY OBSERVATIONS DESC;

