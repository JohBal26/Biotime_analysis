{{ config(materialized='table') }}

SELECT DISTINCT
    MD5(
        CONCAT(
            COALESCE(TO_VARCHAR(observation_year), 'NULL'),
            '|',
            COALESCE(TO_VARCHAR(observation_month), 'NULL'),
            '|',
            COALESCE(TO_VARCHAR(observation_day), 'NULL')
        )
    ) AS date_key,

    observation_year,
    observation_month,
    observation_day,

    FLOOR(observation_year / 10) * 10 AS decade,

    CASE
        WHEN observation_month BETWEEN 1 AND 3 THEN 1
        WHEN observation_month BETWEEN 4 AND 6 THEN 2
        WHEN observation_month BETWEEN 7 AND 9 THEN 3
        WHEN observation_month BETWEEN 10 AND 12 THEN 4
        ELSE NULL
    END AS quarter,

    CASE
        WHEN observation_year IS NOT NULL
            AND observation_month BETWEEN 1 AND 12
            AND observation_day BETWEEN 1 AND 31
            THEN TRY_TO_DATE(
                CONCAT(
                    TO_VARCHAR(observation_year),
                    '-',
                    LPAD(TO_VARCHAR(observation_month), 2, '0'),
                    '-',
                    LPAD(TO_VARCHAR(observation_day), 2, '0')
                ),
                'YYYY-MM-DD'
            )
        ELSE NULL
    END AS observation_date,

    CASE
        WHEN observation_date IS NOT NULL THEN 'Day'
        WHEN observation_year IS NOT NULL
            AND observation_month BETWEEN 1 AND 12 THEN 'Month'
        WHEN observation_year IS NOT NULL THEN 'Year'
        ELSE 'Unknown'
    END AS temporal_resolution

FROM {{ ref('stg_allrawdata') }}
