SELECT
    id_methods AS method_id,
    study_id,
    methods AS methodology,
    summary_methods AS methodology_summary
FROM {{ source('BIOTIME_RAW','METHODS') }}
