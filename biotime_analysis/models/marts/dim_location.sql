SELECT DISTINCT
    MD5(
        CONCAT(
            TO_VARCHAR(latitude),
            '|',
            TO_VARCHAR(longitude)
        )
    ) AS location_key,

    latitude,
    longitude,

    CASE
        WHEN latitude > 0 THEN 'Northern'
        WHEN latitude < 0 THEN 'Southern'
        ELSE 'Equator'
    END AS latitudinal_hemisphere,

    CASE
        WHEN longitude > 0 THEN 'Eastern'
        WHEN longitude < 0 THEN 'Western'
        ELSE 'Prime Meridian'
    END AS longitudinal_hemisphere,

    ABS(latitude) AS absolute_latitude

FROM {{ ref('stg_allrawdata') }}
