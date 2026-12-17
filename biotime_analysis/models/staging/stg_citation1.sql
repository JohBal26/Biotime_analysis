SELECT
    id_citation1 AS citation_record_id,
    study_id,
    citation_id,
    bib AS bibtex_reference
FROM {{ source('BIOTIME_RAW','CITATION1') }}
-- 'orphan' references included, i.e. unassignable
