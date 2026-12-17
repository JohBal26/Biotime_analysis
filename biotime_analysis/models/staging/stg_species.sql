SELECT
    newid AS taxon_id,
    valid_name,
    genus,
    family,
    "ORDER" AS taxonomic_order,
    class AS taxonomic_class,
    phylum,
    kingdom,
    package AS taxonomic_package,
    resolution AS taxonomic_resolution,
    taxon AS taxon_group
FROM {{ source('BIOTIME_RAW','SPECIES') }}
