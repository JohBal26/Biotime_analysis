USE ROLE ACCOUNTADMIN;
USE WAREHOUSE BIOTIME_WH;
USE DATABASE BIOTIME;
USE SCHEMA RAW;

-- create ALLRAWDATA TABLE
CREATE TABLE IF NOT EXISTS ALLRAWDATA (
    id_all_raw_data NUMBER(38,0) NOT NULL,
    abundance FLOAT,
    biomass FLOAT,
    id_species NUMBER(38,0),
    sample_desc VARCHAR(200) NOT NULL,
    lat NUMBER(10,6) NOT NULL,
    lon NUMBER(11,6) NOT NULL,
    depth FLOAT,
    day NUMBER(38,0),
    month NUMBER(38,0),
    year NUMBER(38,0),
    study_id NUMBER(38,0),
    newID NUMBER(38,0) NOT NULL;

    CONSTRAINT PK_ALLRAWDATA
        PRIMARY KEY (ID_ALL_RAW_DATA)
);

DROP TABLE ALLRAWDATA;

-- create METADDATA TABLE
CREATE TABLE IF NOT EXISTS METADATA (
    study_id NUMBER(38,0),
    realm VARCHAR,
    climate VARCHAR,
    general_treat VARCHAR,
    treatment VARCHAR,
    treat_comments VARCHAR,
    treat_date VARCHAR, -- mostly NA, but should be DATE
    cen_latitude NUMBER(10,8),
    cen_longitude NUMBER(10,8),
    habitat VARCHAR,
    protected_area VARCHAR, -- should be BOOLEAN
    area VARCHAR, -- should be number, maybe square metres
    biome_map VARCHAR, 
    taxa VARCHAR,
    organisms VARCHAR,
    title VARCHAR,
    ab_bio VARCHAR(2),
    data_points NUMBER(38,0),
    start_year NUMBER(4,0),
    end_year NUMBER(4,0),
    cent_lat NUMBER(10,8),
    cent_long NUMBER(10,8),
    number_of_species NUMBER(38,0),
    number_of_samples NUMBER(38,0),
    number_lat_long NUMBER(38,0),
    total NUMBER(38,0),
    grain_size_text VARCHAR,
    area_sq_km VARCHAR, -- should be number, square kilometres
    contact_1 VARCHAR,
    contact_2 VARCHAR,
    cont_1_mail VARCHAR,
    cont_2_mail VARCHAR,
    permissions VARCHAR,
    web_link VARCHAR,
    data_source VARCHAR,
    date_to_db VARCHAR, -- should be timestamp
    methods VARCHAR,
    summary_methods VARCHAR,
    link_id NUMBER(38,0),
    comments VARCHAR,
    dates_changed VARCHAR,
    curator VARCHAR,
    loc_added VARCHAR,
    date_study_added VARCHAR,
    abundance_type VARCHAR,
    biomass_type VARCHAR,
    sample_desc_name VARCHAR,
);

DROP TABLE METADATA;