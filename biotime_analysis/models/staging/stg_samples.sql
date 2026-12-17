SELECT
    id_sample AS sample_type_id,
    id_treat AS treatment_id,
    sample_desc_name AS sample_description_name
FROM {{ source('BIOTIME_RAW','SAMPLES') }}
