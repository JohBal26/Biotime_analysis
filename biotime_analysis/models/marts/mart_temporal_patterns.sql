SELECT
    s.realm,
    d.decade,

    COUNT(*) AS number_of_observations,
    COUNT(DISTINCT f.study_id) AS number_of_studies,
    COUNT(DISTINCT f.sample_key) AS number_of_samples,
    COUNT(DISTINCT f.location_key) AS number_of_locations,
    COUNT(DISTINCT f.taxon_id) AS observed_taxa,

    COUNT(DISTINCT CASE
        WHEN t.is_species_level THEN f.taxon_id
    END) AS observed_species_level_taxa,

    MIN(d.observation_year) AS first_observation_year,
    MAX(d.observation_year) AS last_observation_year,

    COUNT(DISTINCT d.observation_year) AS years_with_data

FROM {{ ref('fct_observations') }} AS f

JOIN {{ ref('dim_study') }} AS s
    ON f.study_id = s.study_id
JOIN {{ ref('dim_date') }} AS d
    ON f.date_key = d.date_key
JOIN {{ ref('dim_taxon') }} AS t
    ON f.taxon_id = t.taxon_id
GROUP BY
    s.realm,
    d.decade
    