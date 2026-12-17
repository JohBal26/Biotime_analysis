SELECT
    s.study_id,
    s.study_title,
    s.realm,
    s.climate,
    s.habitat,
    s.abundance_type,
    s.biomass_type,
    s.start_year,
    s.end_year,
    s.study_duration_years,

    COUNT(*) AS number_of_observations,
    COUNT(DISTINCT f.sample_key) AS number_of_samples,
    COUNT(DISTINCT f.location_key) AS number_of_locations,
    COUNT(DISTINCT d.observation_year) AS years_with_data,
    COUNT(DISTINCT f.taxon_id) AS observed_taxa,

    COUNT(DISTINCT CASE
        WHEN t.is_species_level THEN f.taxon_id
    END) AS observed_species_level_taxa,

    ROUND(
        COUNT(*) * 1.0
        / NULLIF(COUNT(DISTINCT f.sample_key), 0), -- avoid zero division
        2
    ) AS observations_per_sample

FROM {{ ref('fct_observations') }} AS f
JOIN {{ ref('dim_study') }} AS s
    ON f.study_id = s.study_id
JOIN {{ ref('dim_taxon') }} AS t
    ON f.taxon_id = t.taxon_id
JOIN {{ ref('dim_date') }} AS d
    ON f.date_key = d.date_key
GROUP BY
    s.study_id,
    s.study_title,
    s.realm,
    s.climate,
    s.habitat,
    s.abundance_type,
    s.biomass_type,
    s.start_year,
    s.end_year,
    s.study_duration_years
