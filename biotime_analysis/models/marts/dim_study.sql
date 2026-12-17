SELECT
    ds.study_id,
    ds.dataset_id,
    ds.study_title,
    ds.taxa,
    ds.organisms,
    -- Environmental characteristics
    s.realm,
    s.climate,
    s.habitat,
    s.biome_map,
    s.protected_area,

    -- Environmental treatments
    s.general_treatment,
    s.treatment,
    s.treatment_comments,
    s.treatment_date,

    -- Temporal coverage
    ds.start_year,
    ds.end_year,
    ds.number_of_sampling_years,
    ds.end_year - ds.start_year + 1 AS study_duration_years,
    ds.centroid_latitude,
    ds.centroid_longitude,
    ds.area_square_km,
    ds.number_of_locations,

    -- Spatial coverage
    ds.number_of_species,
    ds.number_of_samples,
    ds.reported_total_records,
    ds.sampling_grain_size,

    -- Measurement types
    ds.measurement_category,
    ds.abundance_type_id,
    a.abundance_type,
    ds.biomass_type_id,
    b.biomass_type,

    -- Sample description format
    ds.sample_type_id,
    sa.sample_description_name,

    -- Methodology
    m.methodology,
    m.methodology_summary,

    -- Curation
    c.curator,
    c.study_added_date,
    c.curation_comments
FROM {{ ref('stg_datasets') }} AS ds
LEFT JOIN {{ ref('stg_site') }} AS s
    ON ds.study_id = s.study_id
LEFT JOIN {{ ref('stg_abundance') }} AS a
    ON ds.abundance_type_id = a.abundance_type_id
LEFT JOIN {{ ref('stg_biomass') }} AS b
    ON ds.biomass_type_id = b.biomass_type_id
LEFT JOIN {{ ref('stg_samples') }} AS sa
    ON ds.sample_type_id = sa.sample_type_id
LEFT JOIN {{ ref('stg_methods') }} AS m
    ON ds.study_id = m.study_id
LEFT JOIN {{ ref('stg_curation') }} AS c
    ON ds.study_id = c.study_id
