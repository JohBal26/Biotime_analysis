SELECT
    id_contacts AS contact_id,
    study_id,
    contact_1 AS primary_contact,
    contact_2 AS secondary_contact,
    cont_1_mail AS primary_contact_email,
    cont_2_mail AS secondary_contact_email,
    permissions AS data_permissions,
    web_link,
    data_source,
    date_to_db AS date_added_to_database
FROM {{ source('BIOTIME_RAW','CONTACTS') }}
