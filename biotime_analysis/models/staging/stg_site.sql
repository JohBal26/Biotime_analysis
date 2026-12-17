SELECT
    id_site AS site_id,
    study_id,
    realm,
    climate,
    general_treat AS general_treatment,
    treatment,
    treat_comments AS treatment_comments,
    treat_date AS treatment_date,
    cen_latitude AS centroid_latitude,
    cen_longitude AS centroid_longitude,
    habitat,
    protected_area,
    area AS site_area,
    biome_map
FROM {{ source('BIOTIME_RAW','SITE') }}
