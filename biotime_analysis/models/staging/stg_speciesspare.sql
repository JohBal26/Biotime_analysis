SELECT
    id_species AS original_species_id,
    origspecies AS original_species_name,
    genus,
    species AS species_name,
    genus_species,
    valid_name,
    family,
    "ORDER" AS taxonomic_order,
    class AS taxonomic_class,
    phylum,
    kingdom,
    package AS taxonomic_package,
    resolution AS taxonomic_resolution,
    comments,
    taxon AS taxon_group,
    newid AS taxon_id
FROM {{ source('BIOTIME_RAW','SPECIESSPARE') }}
