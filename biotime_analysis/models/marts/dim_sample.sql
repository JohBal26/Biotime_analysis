SELECT DISTINCT
    MD5(
        CONCAT(
            TO_VARCHAR(study_id),
            '|',
            sample_description
        )
    ) AS sample_key,
    study_id,
    sample_description

FROM {{ ref('stg_allrawdata') }}
