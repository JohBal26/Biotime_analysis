SELECT
    o.observation_id,

    -- Foreign keys
    o.study_id,
    o.taxon_id,

    MD5(
        CONCAT(
            TO_VARCHAR(o.study_id),
            '|',
            o.sample_description
        )
    ) AS sample_key,

    MD5(
        CONCAT(
            TO_VARCHAR(o.latitude),
            '|',
            TO_VARCHAR(o.longitude)
        )
    ) AS location_key,

    MD5(
        CONCAT(
            COALESCE(TO_VARCHAR(o.observation_year), 'NULL'),
            '|',
            COALESCE(TO_VARCHAR(o.observation_month), 'NULL'),
            '|',
            COALESCE(TO_VARCHAR(o.observation_day), 'NULL')
        )
    ) AS date_key,

    -- Original identifier
    o.original_species_id,

    -- Measures
    o.abundance,
    o.biomass,
    o.depth,

    -- Availability flags
    o.abundance IS NOT NULL AS has_abundance,
    o.biomass IS NOT NULL AS has_biomass,
    o.depth IS NOT NULL AS has_depth,

    -- Additive measure
    1 AS observation_count

FROM {{ ref('stg_allrawdata') }} AS o
