SELECT
    id_abundance AS abundance_type_id,
    abundance_type
FROM {{ source('BIOTIME_RAW','ABUNDANCE') }}
