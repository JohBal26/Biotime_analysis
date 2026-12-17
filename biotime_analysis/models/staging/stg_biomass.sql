SELECT
    id_biomass AS biomass_type_id,
    biomass_type
FROM {{ source('BIOTIME_RAW','BIOMASS') }}
