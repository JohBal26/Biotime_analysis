SELECT
    id_all_raw_data AS observation_id,
    abundance,
    biomass,
    id_species AS original_species_id,
    sample_desc AS sample_description,
    latitude,
    longitude,
    depth,
    day AS observation_day,
    month AS observation_month,
    year AS observation_year,
    study_id,
    newid AS taxon_id
FROM {{ source('BIOTIME_RAW','ALLRAWDATA') }}
