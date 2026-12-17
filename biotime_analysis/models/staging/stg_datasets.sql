SELECT
    id_datasets AS dataset_id,
    study_id,
    taxa,
    organisms,
    title AS study_title,
    ab_bio AS measurement_category,
    data_points AS number_of_sampling_years,
    start_year,
    end_year,
    cent_lat AS centroid_latitude,
    cent_long AS centroid_longitude,
    number_of_species,
    number_of_samples,
    number_lat_long AS number_of_locations,
    total AS reported_total_records,
    grain_size_text AS sampling_grain_size,
    area_sq_km AS area_square_km,
    TRY_TO_NUMBER(ab_type) AS abundance_type_id, -- avoid type conversion (JOIN)
    TRY_TO_NUMBER(bio_type) AS biomass_type_id,
    TRY_TO_NUMBER(sample_type) AS sample_type_id
FROM {{ source('BIOTIME_RAW','DATASETS') }}
