SELECT
    id_curation AS curation_id,
    study_id,
    link_id,
    comments AS curation_comments,
    dates_changed,
    curator,
    loc_added AS location_added,
    date_study_added AS study_added_date
FROM {{ source('BIOTIME_RAW','CURATION') }}
