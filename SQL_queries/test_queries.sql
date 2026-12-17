USE ROLE ACCOUNTADMIN;
USE WAREHOUSE BIOTIME_WH;
USE DATABASE BIOTIME;
USE SCHEMA RAW;

SELECT
    CURRENT_ACCOUNT(),
    CURRENT_USER(),
    CURRENT_ROLE(),
    CURRENT_DATABASE(),
    CURRENT_SCHEMA(),
    CURRENT_WAREHOUSE();

SELECT * FROM abundance;
DESCRIBE TABLE abundance;

SELECT COUNT(*)
FROM allrawdata
WHERE abundance IS NOT NULL
ORDER BY id_all_raw_data DESC
LIMIT 10;
DESCRIBE TABLE allrawdata;

SELECT * FROM biomass;


-- Validierung staging-Modelle
SELECT 'STG_ABUNDANCE' AS table_name, COUNT(*) AS row_count
FROM STG_ABUNDANCE

UNION ALL
SELECT 'STG_ALLRAWDATA', COUNT(*) FROM STG_ALLRAWDATA
UNION ALL
SELECT 'STG_BIOMASS', COUNT(*) FROM STG_BIOMASS
UNION ALL
SELECT 'STG_CITATION1', COUNT(*) FROM STG_CITATION1
UNION ALL
SELECT 'STG_CONTACTS', COUNT(*) FROM STG_CONTACTS
UNION ALL
SELECT 'STG_CURATION', COUNT(*) FROM STG_CURATION
UNION ALL
SELECT 'STG_DATASETS', COUNT(*) FROM STG_DATASETS
UNION ALL
SELECT 'STG_METHODS', COUNT(*) FROM STG_METHODS
UNION ALL
SELECT 'STG_SAMPLES', COUNT(*) FROM STG_SAMPLES
UNION ALL
SELECT 'STG_SITE', COUNT(*) FROM STG_SITE
UNION ALL
SELECT 'STG_SPECIES', COUNT(*) FROM STG_SPECIES
UNION ALL
SELECT 'STG_SPECIESSPARE', COUNT(*) FROM STG_SPECIESSPARE

ORDER BY table_name;



-- Validierung dim_study
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT study_id) AS unique_studies,
    COALESCE(COUNT_IF(study_id IS NULL), 0) AS missing_ids
FROM DIM_STUDY;

-- Verteilung der Studien auf die verschiedenen Ökosystemtypen
SELECT
    realm,
    COUNT(*) AS number_of_studies,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM DIM_STUDY
GROUP BY realm
ORDER BY number_of_studies DESC;

-- 
SELECT DISTINCT resolution FROM SPECIES;


-- Validierung dim_taxon
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT taxon_id) AS unique_taxa,
    COALESCE(COUNT_IF(taxon_id IS NULL), 0) AS missing_ids
FROM DIM_TAXON;

-- Taxonomische Auflösung analysieren
SELECT
    taxonomic_resolution,
    COUNT(*) AS number_of_taxa,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM DIM_TAXON
GROUP BY taxonomic_resolution
ORDER BY number_of_taxa DESC;

-- Taxonomische Gruppen analysieren
SELECT
    taxon_group,
    COUNT(*) AS number_of_taxa,
    COALESCE(COUNT_IF(is_species_level), 0) AS species_level_taxa,
    COUNT(DISTINCT family) AS number_of_families,
    COUNT(DISTINCT genus) AS number_of_genera
FROM DIM_TAXON
GROUP BY taxon_group
ORDER BY number_of_taxa DESC;

-- Validierung dim_sample
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT sample_key) AS unique_samples,
    COALESCE(COUNT_IF(sample_key IS NULL), 0) AS missing_keys
FROM DIM_SAMPLE;

-- Validierung dim_location
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT location_key) AS unique_locations,
    COALESCE(COUNT_IF(location_key IS NULL), 0) AS missing_keys,
    MIN(latitude) AS min_latitude,
    MAX(latitude) AS max_latitude,
    MIN(longitude) AS min_longitude,
    MAX(longitude) AS max_longitude
FROM DIM_LOCATION;

-- geografische Analyse
SELECT
    latitudinal_hemisphere,
    COUNT(*) AS number_of_locations,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM DIM_LOCATION
GROUP BY latitudinal_hemisphere
ORDER BY number_of_locations DESC;

-- Validierung dim_date
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT date_key) AS unique_dates,
    COALESCE(COUNT_IF(date_key IS NULL), 0) AS missing_keys,
    MIN(observation_year) AS first_year,
    MAX(observation_year) AS last_year
FROM DIM_DATE;

-- zeitliche Auflösung analysieren
SELECT
    temporal_resolution,
    COUNT(*) AS number_of_date_combinations
FROM DIM_DATE
GROUP BY temporal_resolution
ORDER BY number_of_date_combinations DESC;


-- Eindeutigkeit der Faktentabelle
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT observation_id) AS unique_observations,
    COALESCE(
        COUNT_IF(observation_id IS NULL),
        0
    ) AS missing_ids,
    SUM(observation_count) AS total_observations
FROM FCT_OBSERVATIONS;

-- referenzielle Integrität
-- Hat jeder FK in Faktentabelle einen passenden Datensatz in der jeweiligen Dimension?
SELECT
    COALESCE(
        COUNT_IF(s.study_id IS NULL), 0
    ) AS orphan_studies,

    COALESCE(
        COUNT_IF(t.taxon_id IS NULL), 0
    ) AS orphan_taxa,

    COALESCE(
        COUNT_IF(sa.sample_key IS NULL), 0
    ) AS orphan_samples,

    COALESCE(
        COUNT_IF(l.location_key IS NULL), 0
    ) AS orphan_locations,

    COALESCE(
        COUNT_IF(d.date_key IS NULL), 0
    ) AS orphan_dates,

    COUNT(*) AS rows_after_joins

FROM FCT_OBSERVATIONS f

LEFT JOIN DIM_STUDY s
    ON f.study_id = s.study_id

LEFT JOIN DIM_TAXON t
    ON f.taxon_id = t.taxon_id

LEFT JOIN DIM_SAMPLE sa
    ON f.sample_key = sa.sample_key

LEFT JOIN DIM_LOCATION l
    ON f.location_key = l.location_key

LEFT JOIN DIM_DATE d
    ON f.date_key = d.date_key;



-- Vollständigkeit der Messwerte
SELECT
    CASE
        WHEN has_abundance AND has_biomass
            THEN 'Abundance and biomass'
        WHEN has_abundance
            THEN 'Abundance only'
        WHEN has_biomass
            THEN 'Biomass only'
        ELSE 'No measurements'
    END AS measurement_availability,

    COUNT(*) AS number_of_observations,

    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage

FROM FCT_OBSERVATIONS
GROUP BY measurement_availability
ORDER BY number_of_observations DESC;

---- Erste Analyse mit dem vollständigen Star Schema
-- Aufgabe: Ermittle die Anzahl der Beobachtungen, Studien, beobachteten Taxa und beobachteten Taxa auf Artebene nach Ökosystemtyp und Jahrzehnt.
SELECT
    s.realm,
    d.decade,

    SUM(f.observation_count) AS number_of_observations,

    COUNT(DISTINCT f.study_id) AS number_of_studies,

    COUNT(DISTINCT f.taxon_id) AS observed_taxa,

    COUNT(
        DISTINCT CASE
            WHEN t.is_species_level
                THEN f.taxon_id
        END
    ) AS observed_species_level_taxa

FROM FCT_OBSERVATIONS f

JOIN DIM_STUDY s
    ON f.study_id = s.study_id

JOIN DIM_DATE d
    ON f.date_key = d.date_key

JOIN DIM_TAXON t
    ON f.taxon_id = t.taxon_id

GROUP BY
    s.realm,
    d.decade

ORDER BY
    s.realm,
    d.decade;