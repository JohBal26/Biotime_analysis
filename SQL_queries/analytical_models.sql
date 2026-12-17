------ Analytical Data Marts ------
-- Validierung Geographical Coverage


USE ROLE ACCOUNTADMIN;
USE WAREHOUSE BIOTIME_WH;
USE DATABASE BIOTIME;
USE SCHEMA RAW;

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT location_key) AS unique_locations,
    SUM(number_of_observations) AS total_observations
FROM MART_GEOGRAPHIC_COVERAGE;

-- Validierung temporal biodiversity patterns
SELECT
    realm,
    COUNT(*) AS number_of_decade_groups,
    SUM(number_of_observations) AS total_observations,
    MIN(first_observation_year) AS first_year,
    MAX(last_observation_year) AS last_year
FROM MART_TEMPORAL_PATTERNS
GROUP BY realm;

-- Validierung Sampling Effort & Species Richness
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT study_id) AS unique_studies,
    SUM(number_of_observations) AS total_observations
FROM MART_SAMPLING_EFFORT;

-- Validierung von allen
SELECT
    'GEOGRAPHIC_COVERAGE' AS model_name,
    COUNT(*) AS total_rows,
    SUM(number_of_observations) AS total_observations
FROM MART_GEOGRAPHIC_COVERAGE

UNION ALL

SELECT
    'TEMPORAL_PATTERNS',
    COUNT(*),
    SUM(number_of_observations)
FROM MART_TEMPORAL_PATTERNS

UNION ALL

SELECT
    'SAMPLING_EFFORT',
    COUNT(*),
    SUM(number_of_observations)
FROM MART_SAMPLING_EFFORT;
