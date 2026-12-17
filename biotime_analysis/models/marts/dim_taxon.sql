SELECT
    taxon_id,
    valid_name,
    kingdom,
    phylum,
    taxonomic_class,
    taxonomic_order,
    family,
    genus,
    taxonomic_resolution,
    taxonomic_package,
    taxon_group,

    COALESCE( -- NULL values -> FALSE
        LOWER(TRIM(taxonomic_resolution)) = 'species', -- unify 'species' 
        FALSE
    ) AS is_species_level

FROM {{ ref('stg_species') }}
