# BioTIME Analytics – Global Biodiversity Change

### End-to-End Data Engineering and Exploratory Biodiversity Analytics

**MariaDB · Snowflake · SQL · dbt · Snowpark · Python · Pandas · NumPy · Plotly**

---

## 1. Project Overview

BioTIME Analytics is an end-to-end data engineering and exploratory biodiversity analytics project based on the BioTIME 2.0 database, a global collection of ecological assemblage time-series data.

The project combines biological expertise with modern data engineering and analytical technologies to investigate the spatial and temporal coverage of biodiversity observations across marine, terrestrial and freshwater ecosystems.

The primary objective was to transform a large relational scientific database into a structured, validated and analytics-ready data warehouse and to develop interactive visualizations using Python within Snowflake.

The project covers the entire data lifecycle:

- Relational source database ingestion
- Exploratory data analysis
- Data migration to a cloud data warehouse
- Data cleaning and standardization
- Dimensional data modeling
- Automated data quality testing
- Analytical data aggregation
- Interactive scientific visualization
- Critical interpretation of ecological data

### Dataset at a Glance

| Metric | Value |
|---|---:|
| Biological observation records | 11,989,233 |
| Scientific studies | 708 |
| Observed taxa | 57,494 |
| Taxonomic reference records | 61,295 |
| Temporal coverage | 1874–2023 |
| Original database tables | 12 |
| Total source database records | 12,120,683 |
| Ecological realms | 3 |

---

## 2. Project Motivation

As a biologist with a doctoral degree and a strong interest in environmental data analysis, I developed this project to combine my scientific background with modern data engineering and data analytics skills.

Large ecological databases provide valuable opportunities to investigate biodiversity patterns. However, their size, heterogeneous sampling methodologies, complex taxonomic structures and varying data quality present significant technical and scientific challenges.

This project addresses these challenges by developing a reproducible data pipeline that transforms raw ecological observations into accessible analytical datasets.

Rather than drawing direct conclusions about global biodiversity loss or gain, the project focuses on understanding biodiversity data coverage, observed taxonomic richness and sampling effort as important prerequisites for more advanced ecological analyses.

---

## 3. Research and Analytical Objectives

The exploratory analysis focuses on the following questions:

1. How are biodiversity observations distributed geographically across the world?
2. How does observation coverage differ between marine, terrestrial and freshwater ecosystems?
3. How has observed taxonomic richness changed across decades?
4. How has the number of contributing scientific studies changed over time?
5. How does the number of recorded sampling events relate to observed species-level richness across individual studies?
6. What methodological limitations must be considered when interpreting global biodiversity datasets?

---

## 4. Technology Stack

| Technology | Application |
|---|---|
| MariaDB | Relational source database |
| DBeaver | Database management, exploration and CSV export |
| SQL | Data exploration, transformation and validation |
| Snowflake | Cloud data warehouse and analytical processing |
| dbt | Data transformation, dimensional modeling and automated testing |
| Snowpark | Python-based access to Snowflake data |
| Pandas | DataFrame manipulation and aggregation |
| NumPy | Numerical calculations and transformations |
| Plotly | Interactive scientific visualizations |
| Jupyter Notebook | Reproducible exploratory data analysis |
| GitHub | Version control and project documentation |

---

## 5. Data Architecture

The project follows a layered data warehouse architecture that separates source data, standardized transformations, dimensional models and analytical datasets.

```mermaid
flowchart TD
    A["BioTIME 2.0 SQL Dump"] --> B["MariaDB"]
    B --> C["DBeaver: Exploration and CSV Export"]
    C --> D["Snowflake Internal Stage"]
    D --> E["RAW Layer: 12 Tables"]
    E --> F["dbt STAGING: 12 Models"]
    F --> G["Star Schema: 5 Dimensions and 1 Fact Table"]
    G --> H["Automated dbt Data Quality Tests"]
    G --> I["3 Analytical Data Marts"]
    I --> J["Snowpark and Pandas"]
    J --> K["Jupyter Notebook and Plotly"]
```

### Architectural Principles

- Preservation of the original source data
- Separation of ingestion, transformation and analytics
- Modular and reusable SQL models
- Explicit definition of data granularity
- Reproducible data transformations
- Automated structural data quality checks
- Efficient analytical queries through pre-aggregation
- Scientifically responsible interpretation of results

---

## 6. Source Database – BioTIME 2.0

The original BioTIME 2.0 relational database was imported into a local MariaDB instance using the provided SQL dump.

DBeaver was used to explore the database structure, inspect individual tables, investigate logical relationships and perform initial data quality assessments.

### Original Database Structure

| Table | Number of Records | Description |
|---|---:|---|
| ALLRAWDATA | 11,989,233 | Individual biological observation records |
| SPECIESSPARE | 65,101 | Original taxonomic assignments and mappings |
| SPECIES | 61,295 | Standardized taxonomic information |
| CITATION1 | 1,174 | Scientific literature references |
| DATASETS | 708 | Study-level metadata |
| SITE | 708 | Environmental and geographical study information |
| METHODS | 708 | Sampling methodologies |
| CONTACTS | 708 | Data provider and contact information |
| CURATION | 708 | Data curation information |
| SAMPLE | 328 | Sampling description definitions |
| ABUNDANCE | 6 | Abundance measurement types |
| BIOMASS | 6 | Biomass measurement types |
| **Total** | **12,120,683** | |

### Original Entity Relationship Diagram

```mermaid
erDiagram
    DATASETS ||..o{ ALLRAWDATA : "STUDY_ID"
    DATASETS ||..|| SITE : "STUDY_ID"
    DATASETS ||..|| METHODS : "STUDY_ID"
    DATASETS ||..|| CONTACTS : "STUDY_ID"
    DATASETS ||..|| CURATION : "STUDY_ID"
    DATASETS o|..o{ CITATION1 : "STUDY_ID"

    SPECIES ||..o{ ALLRAWDATA : "newID"
    SPECIES ||..o{ SPECIESSPARE : "newID"
    SPECIESSPARE }o..o{ ALLRAWDATA : "ID_SPECIES"

    ABUNDANCE ||..o{ DATASETS : "AB_TYPE"
    BIOMASS ||..o{ DATASETS : "BIO_TYPE"
    SAMPLE ||..o{ DATASETS : "SAMPLE_TYPE"

    ALLRAWDATA {
        int ID_ALL_RAW_DATA PK
        int STUDY_ID
        int ID_SPECIES
        int newID
        float ABUNDANCE
        float BIOMASS
        varchar SAMPLE_DESC
        decimal LATITUDE
        decimal LONGITUDE
        float DEPTH
        int YEAR
        int MONTH
        int DAY
    }

    DATASETS {
        int ID_DATASETS PK
        int STUDY_ID
        varchar TITLE
        varchar TAXA
        int START_YEAR
        int END_YEAR
        varchar AB_TYPE
        varchar BIO_TYPE
        varchar SAMPLE_TYPE
    }

    SPECIES {
        int newID
        text valid_name
        text GENUS
        text family
        text kingdom
        text resolution
    }

    SPECIESSPARE {
        bigint ID_SPECIES
        int newID
        text origSpecies
        text valid_name
    }

    SITE {
        int ID_SITE PK
        int STUDY_ID
        varchar REALM
        varchar CLIMATE
        varchar HABITAT
    }

    METHODS {
        int ID_METHODS PK
        int STUDY_ID
        text METHODS
    }

    CONTACTS {
        int ID_CONTACTS PK
        int STUDY_ID
    }

    CURATION {
        int ID_CURATION PK
        int STUDY_ID
        text COMMENTS
    }

    CITATION1 {
        int ID_CITATION1 PK
        int STUDY_ID
        int CITATION_ID
        text BIB
    }

    SAMPLE {
        bigint ID_SAMPLE
        tinyint ID_TREAT
        text SAMPLE_DESC_NAME
    }

    ABUNDANCE {
        int ID_ABUNDANCE PK
        varchar ABUNDANCE_TYPE
    }

    BIOMASS {
        int ID_BIOMASS PK
        varchar BIOMASS_TYPE
    }
```

The ERD represents selected attributes and logical relationships identified in the original SQL schema and through data validation.

The source database does not explicitly enforce foreign key constraints. Therefore, the displayed cardinalities describe observed or intended relationships rather than database-enforced constraints.

In particular, the original species identifier in SPECIESSPARE is not unique, which requires careful handling to prevent unintended row multiplication during joins.

---

## 7. Initial Data Exploration and Quality Assessment

Before migrating the data to Snowflake, the source database was investigated using SQL.

The exploratory data analysis included:

- Table-level record counts
- Primary key uniqueness
- Missing values
- Logical foreign key relationships
- Taxonomic identifier consistency
- Temporal coverage
- Geographic coordinate ranges
- Abundance and biomass availability
- Sampling description structures
- Measurement type definitions

### Measurement Availability

Not all studies provide both abundance and biomass measurements.

| Measurement Category | Observation Records | Percentage |
|---|---:|---:|
| Abundance only | 8,644,306 | 72.10% |
| Abundance and biomass | 2,105,252 | 17.56% |
| Biomass only | 1,239,675 | 10.34% |
| Neither measurement | 0 | 0.00% |

Missing abundance or biomass values were therefore preserved rather than replaced with zero.

A missing measurement does not necessarily indicate a data quality issue, as different studies may use different ecological measurement approaches.

### Identified Source Data Limitations

The initial assessment identified several characteristics requiring attention during data modeling:

- Missing measurements resulting from different study designs
- Heterogeneous abundance and biomass measurement types
- Different levels of taxonomic resolution
- Non-unique original species identifiers
- Duplicate sampling description definitions
- Incomplete temporal information
- 13 literature reference records without a corresponding study entry

These characteristics were considered during subsequent transformations.

---

## 8. Data Ingestion into Snowflake

Following the initial database exploration, all twelve source tables were exported from MariaDB as CSV files using DBeaver.

The largest table, ALLRAWDATA, was split into 15 CSV files to facilitate the upload process.

A total of 26 CSV files were transferred to Snowflake.

### Snowflake Infrastructure

| Object | Configuration |
|---|---|
| Database | BIOTIME |
| Virtual Warehouse | BIOTIME_WH |
| Warehouse Size | X-Small |
| Auto Suspend | 60 seconds |
| Auto Resume | Enabled |
| Internal Stage | MARIADB_STAGE |
| File Format | FF_MARIADB_CSV |
| Source Schema | RAW |
| Loading Method | COPY INTO |

The warehouse was configured with automatic suspension to minimize unnecessary compute consumption during development.

### Internal Stage Structure

```text
MARIADB_STAGE/
├── rawdata/
│   ├── allrawdata.csv
│   ├── allrawdata_2.csv
│   ├── ...
│   └── allrawdata_15.csv
└── reference/
    ├── abundance.csv
    ├── biomass.csv
    ├── citation1.csv
    ├── contacts.csv
    ├── curation.csv
    ├── datasets.csv
    ├── methods.csv
    ├── sample.csv
    ├── site.csv
    ├── species.csv
    └── speciesspare.csv
```

### Loading Strategy

The Snowflake RAW tables were explicitly defined based on the original MariaDB schema rather than relying exclusively on automatic schema inference.

Particular attention was paid to:

- Numeric precision
- Geographic coordinate precision
- UTF-8 encoding
- NULL value handling
- Quoted CSV fields
- Multiline text fields
- Column order and column count consistency
- Original primary key definitions

The original SAMPLE table was renamed to SAMPLES in Snowflake to avoid a reserved keyword conflict.

Example loading statement:

```sql
COPY INTO ALLRAWDATA
FROM @BIOTIME.INGEST.MARIADB_STAGE/rawdata/
PATTERN = '.*allrawdata(_[0-9]+)?[.]csv$'
FILE_FORMAT = (
    FORMAT_NAME = 'BIOTIME.INGEST.FF_MARIADB_CSV'
)
ON_ERROR = 'ABORT_STATEMENT';
```

### Post-Load Validation

Following ingestion, record counts from MariaDB and Snowflake were compared for all twelve tables.

All table-level record counts matched the source database.

Additional validation confirmed:

| Quality Check | Result |
|---|---:|
| Duplicate observation IDs | 0 |
| Missing study IDs in observation records | 0 |
| Observations without a matching study | 0 |
| Observations without a matching standardized taxon | 0 |
| Observations without abundance and biomass | 0 |
| Source-to-target record count mismatches | 0 |

The 13 unmatched literature reference records were already present in the source database and were not introduced during migration.

---

## 9. Data Transformation with dbt

The dbt project was developed directly within Snowflake.

The transformation process was divided into three logical modeling layers:

- Staging models
- Dimensional data models
- Analytical data marts

The source tables were defined centrally in `sources.yml`.

The dbt `source()` function was used to reference original RAW tables, while `ref()` was used to reference other dbt models and establish model dependencies.

### 9.1 Staging Layer

Twelve staging models were created, corresponding to the twelve original source tables.

| Staging Model | Source Table |
|---|---|
| stg_abundance | ABUNDANCE |
| stg_allrawdata | ALLRAWDATA |
| stg_biomass | BIOMASS |
| stg_citation1 | CITATION1 |
| stg_contacts | CONTACTS |
| stg_curation | CURATION |
| stg_datasets | DATASETS |
| stg_methods | METHODS |
| stg_samples | SAMPLES |
| stg_site | SITE |
| stg_species | SPECIES |
| stg_speciesspare | SPECIESSPARE |

The staging layer provides a standardized interface between the original data and the analytical models.

The main transformations included:

- Consistent English column naming
- Descriptive attribute names
- Standardized identifiers
- Relevant data type conversions
- Preservation of missing values
- Preparation of logical relationships for downstream joins

Example staging model:

```sql
SELECT
    id_abundance AS abundance_type_id,
    abundance_type
FROM {{ source('BIOTIME_RAW', 'ABUNDANCE') }}
```

The staging models were designed as views, avoiding unnecessary physical duplication of the original data.

---

## 10. Dimensional Data Modeling

The original relational source database was transformed into a dimensional data model following a star schema architecture.

The model consists of five dimension tables and one central fact table.

### Star Schema

```mermaid
erDiagram
    DIM_STUDY ||--o{ FCT_OBSERVATIONS : study_id
    DIM_TAXON ||--o{ FCT_OBSERVATIONS : taxon_id
    DIM_SAMPLE ||--o{ FCT_OBSERVATIONS : sample_key
    DIM_LOCATION ||--o{ FCT_OBSERVATIONS : location_key
    DIM_DATE ||--o{ FCT_OBSERVATIONS : date_key

    DIM_STUDY {
        int study_id PK
        string study_title
        string realm
        string climate
        string habitat
        int start_year
        int end_year
        string abundance_type
        string biomass_type
    }

    DIM_TAXON {
        int taxon_id PK
        string valid_name
        string kingdom
        string phylum
        string taxonomic_class
        string taxonomic_order
        string family
        string genus
        boolean is_species_level
    }

    DIM_SAMPLE {
        string sample_key PK
        int study_id
        string sample_description
    }

    DIM_LOCATION {
        string location_key PK
        decimal latitude
        decimal longitude
        string latitudinal_hemisphere
        string longitudinal_hemisphere
        decimal absolute_latitude
    }

    DIM_DATE {
        string date_key PK
        int observation_year
        int observation_month
        int observation_day
        int decade
        int quarter
        date observation_date
        string temporal_resolution
    }

    FCT_OBSERVATIONS {
        int observation_id PK
        int study_id FK
        int taxon_id FK
        string sample_key FK
        string location_key FK
        string date_key FK
        float abundance
        float biomass
        float depth
        boolean has_abundance
        boolean has_biomass
        boolean has_depth
        int observation_count
    }
```

The PK and FK labels in this diagram represent the logical analytical keys validated through dbt tests.

### Dimension Tables

| Dimension | Purpose |
|---|---|
| dim_study | Study metadata, environmental characteristics and sampling methodologies |
| dim_taxon | Standardized taxonomic hierarchy and taxonomic resolution |
| dim_sample | Unique study and sample description combinations |
| dim_location | Unique geographic coordinate combinations |
| dim_date | Temporal attributes and observation date resolution |

### Fact Table

The central `fct_observations` model contains all 11,989,233 biological observation records.

**Fact table grain:** One row represents one original BioTIME observation record.

The fact table contains:

- Original observation identifier
- References to the five dimension tables
- Abundance measurements
- Biomass measurements
- Depth or elevation information
- Measurement availability flags
- An additive observation count

The star schema simplifies analytical queries by separating descriptive attributes from observation-level measurements.

---

## 11. Natural Keys and Surrogate Keys

Two different key strategies were implemented.

| Dimension | Key | Strategy |
|---|---|---|
| Study | study_id | Natural key |
| Taxon | taxon_id | Natural key |
| Sample | sample_key | MD5 surrogate key |
| Location | location_key | MD5 surrogate key |
| Date | date_key | MD5 surrogate key |

The study and taxonomic dimensions use existing identifiers from the original database.

For the sample, location and date dimensions, no suitable single-column identifier was available in the source data.

Deterministic MD5 hash keys were therefore generated from combinations of relevant source attributes.

### Surrogate Key Generation

| Dimension | Input Attributes |
|---|---|
| Sample | Study ID and sample description |
| Location | Latitude and longitude |
| Date | Observation year, month and day |

### Rationale

The use of deterministic hash keys provides several advantages:

- Identical input values generate identical keys.
- Existing keys remain stable when additional records are introduced, provided the key-generation logic remains unchanged.
- Composite identifiers are represented by a single column.
- The same keys can be generated independently in dimension and fact models.
- Additional joins are not required solely to retrieve generated dimension keys.

MD5 is used exclusively for deterministic key generation, not for encryption or security purposes.

Although hash collisions are theoretically possible, key uniqueness and referential integrity are checked using automated dbt tests.

Consistent input formatting and NULL handling are essential to ensure that key generation remains reproducible.

---

## 12. Automated Data Quality Testing

Automated data quality tests were implemented using dbt.

The tests are defined in the model-level `schema.yml` file and can be executed independently of model materialization.

### Implemented Test Types

| Test | Purpose |
|---|---|
| unique | Ensures key uniqueness |
| not_null | Ensures required identifiers are present |
| relationships | Validates logical relationships between facts and dimensions |
| accepted_values | Validates predefined categorical or numeric values |

The tests validate:

- Dimension key uniqueness
- Observation identifier uniqueness
- Completeness of required keys
- Referential integrity between the fact table and all five dimensions
- Valid ecological realm categories
- Valid temporal resolution categories
- Consistency of the observation count measure

All configured tests passed during project validation.

Example test definition:

```yaml
version: 2

models:
  - name: dim_study
    columns:
      - name: study_id
        data_tests:
          - unique
          - not_null

  - name: fct_observations
    columns:
      - name: study_id
        data_tests:
          - not_null
          - relationships:
              to: ref('dim_study')
              field: study_id
```

Automated testing supports reproducibility and provides an important foundation for future data updates.

However, structural data quality tests do not automatically establish the scientific validity or ecological comparability of individual observations.

---

## 13. Analytical Data Marts

Three analytical data marts were developed on top of the dimensional data model.

These models pre-aggregate frequently used metrics in Snowflake, reducing the volume of data required for subsequent Python-based visualization.

### Data Mart Overview

| Data Mart | Granularity | Records |
|---|---|---:|
| mart_geographic_coverage | Geographic location and ecological realm | 553,344 |
| mart_temporal_patterns | Decade and ecological realm | 37 |
| mart_sampling_effort | Individual study | 708 |

### 13.1 Geographic Coverage

The geographic coverage mart provides spatially aggregated biodiversity observation metrics.

Key attributes and metrics include:

- Geographic coordinates
- Ecological realm
- Number of observation records
- Number of contributing studies
- Number of unique sample identifiers
- Observed taxonomic richness
- Observed species-level richness
- First and last observation year

This model provides the foundation for global biodiversity coverage maps.

### 13.2 Temporal Patterns

The temporal patterns mart aggregates biodiversity observations by decade and ecological realm.

Key metrics include:

- Number of observations
- Number of contributing studies
- Number of sampling events
- Number of geographic locations
- Observed taxonomic richness
- Observed species-level richness
- Number of years with available data

The model supports exploratory comparisons of temporal data coverage and observed biodiversity patterns.

### 13.3 Sampling Effort

The sampling effort mart aggregates biodiversity observations at the study level.

Key metrics include:

- Number of observation records
- Number of unique sample identifiers
- Number of geographic locations
- Study duration
- Observed taxonomic richness
- Observed species-level richness
- Average observation records per sample identifier

This model supports exploratory comparisons of sampling effort and observed species richness across individual studies.

### Data Mart Validation

All three analytical data marts were validated against the original fact table.

| Model | Aggregated Rows | Represented Observation Records |
|---|---:|---:|
| Geographic Coverage | 553,344 | 11,989,233 |
| Temporal Patterns | 37 | 11,989,233 |
| Sampling Effort | 708 | 11,989,233 |

The observation record totals were preserved across all three aggregation levels.

### Data Reduction

| Model | Row Reduction Relative to Fact Table |
|---|---:|
| Geographic Coverage | 95.38% |
| Temporal Patterns | 99.9997% |
| Sampling Effort | 99.9941% |

Pre-aggregation reduces the number of rows transferred to the visualization environment and avoids repeatedly executing complex analytical joins.

The reduction represents aggregation rather than deletion of the original observations.

Distinct counts of taxa, studies and samples are not fully additive across aggregation groups and must therefore be interpreted carefully.

---

## 14. Exploratory Data Analysis with Python

The final analytical and visualization layer was implemented in a Jupyter Notebook directly within Snowflake.

Notebook:

`biotime_analytics.ipynb`

Snowpark was used to access the existing Snowflake session without establishing an additional external database connection.

```python
from snowflake.snowpark.context import get_active_session

import pandas as pd
import numpy as np
import plotly.express as px
import plotly.graph_objects as go

session = get_active_session()
```

The analytical data marts were loaded into Pandas DataFrames for further processing and visualization.

```python
df_geo = session.table(
    "MART_GEOGRAPHIC_COVERAGE"
).to_pandas()

df_temporal = session.table(
    "MART_TEMPORAL_PATTERNS"
).to_pandas()

df_sampling = session.table(
    "MART_SAMPLING_EFFORT"
).to_pandas()
```

Column names were standardized to lowercase to ensure consistent DataFrame access.

The transferred DataFrames were validated against the Snowflake data marts before visualization.

### Visualization Design

A consistent ecological color scheme was selected for all visualizations.

| Ecological Realm | Color |
|---|---|
| Marine | Blue – #2878B5 |
| Terrestrial | Green – #3A8D5D |
| Freshwater | Orange – #E5A33D |

Plotly was selected to provide interactive visualizations with hover information, zoom functionality and interactive legends.

---

## 15. Scientific Visualizations

### 15.1 Global Biodiversity Key Metrics

An overview of the dataset, including:

- Total observation records
- Number of scientific studies
- Number of observed taxa
- Temporal coverage

Global distinct counts are calculated directly from the fact table to prevent double counting across aggregated data marts.

### 15.2 Global Biodiversity Coverage

An interactive world map visualizes the geographic distribution of biodiversity observation records.

Geographic coordinates are aggregated to a one-degree grid to reduce the number of displayed points.

Marker sizes are logarithmically transformed to improve the visualization of locations with substantially different observation counts.

The spatial aggregation preserves observation record totals.

The map represents geographic data coverage rather than actual global species richness.

### 15.3 Observations by Ecological Realm

A bar chart compares observation record counts and relative proportions across marine, terrestrial and freshwater ecosystems.

The visualization provides an overview of the representation of different ecological realms within the database.

### 15.4 Temporal Taxonomic Richness

A line chart illustrates observed taxonomic richness across decades and ecological realms.

The visualization highlights temporal patterns in recorded biodiversity while providing additional information on study coverage and sampling effort.

### 15.5 Temporal Study Coverage

A grouped bar chart shows the number of scientific studies contributing observations within each decade.

This visualization provides essential context for interpreting changes in observed taxonomic richness.

### 15.6 Sampling Effort and Observed Species Richness

An interactive scatter plot compares the number of unique sample identifiers with observed species-level richness across individual studies.

Each point represents one scientific study.

The sampling effort axis is logarithmically scaled to accommodate substantial differences in sampling intensity.

The analysis is exploratory and does not include inferential statistical testing or regression modeling.

---

## 16. Scientific Interpretation

A central objective of the project is to distinguish biodiversity patterns from patterns caused by data availability and sampling effort.

### Example: Freshwater Biodiversity Coverage

The temporal data mart illustrates how observed taxonomic richness and study coverage change together across decades.

| Decade | Observed Taxa | Species-Level Taxa | Contributing Studies |
|---|---:|---:|---:|
| 1960s | 130 | 122 | 5 |
| 1970s | 324 | 231 | 20 |
| 1980s | 976 | 686 | 56 |
| 1990s | 2,206 | 1,406 | 88 |
| 2000s | 2,825 | 1,880 | 106 |
| 2010s | 3,045 | 1,990 | 116 |
| 2020s | 1,133 | 692 | 54 |

The increase in observed taxonomic richness between the 1960s and the 2010s occurs alongside an increase in the number of contributing studies.

This highlights the importance of accounting for sampling effort and study coverage when interpreting temporal biodiversity patterns.

The lower values observed in the 2020s cannot be interpreted as direct evidence of biodiversity decline, particularly because the dataset ends in 2023.

---

## 17. Scientific Limitations

Several limitations must be considered when interpreting the analytical results.

### Sampling Bias

Geographic regions with more observations are not necessarily more biodiverse. They may simply have been investigated more intensively.

### Temporal Bias

The number of contributing studies and sampling events varies substantially across decades.

Changes in observed taxonomic richness may therefore reflect differences in research activity rather than actual ecological changes.

### Methodological Heterogeneity

The source studies use different sampling designs, measurement methods and units.

Abundance and biomass measurements cannot be directly aggregated across all studies without appropriate methodological standardization.

### Taxonomic Resolution

Not all observations are identified at the species level.

The analysis therefore distinguishes between observed taxa and explicitly identified species-level taxa.

### Sampling Effort

The number of unique combinations of study ID and sample description is used as an operational proxy for sampling effort.

This does not represent a fully standardized ecological measure of sampling intensity.

### Spatial Aggregation

The one-degree geographic grid improves visualization performance but does not represent equal-area spatial units across different latitudes.

### Incomplete Temporal Coverage

The final decade is incomplete because the dataset ends in 2023.

### Exploratory Nature of the Analysis

The project does not attempt to estimate global biodiversity loss or gain.

Such conclusions would require additional statistical methods, standardized sampling effort, comparable ecological time series and careful consideration of study-specific methodologies.

---

## 18. Repository Structure

```text
biotime_analysis/
├── analyses/
├── macros/
├── models/
│   ├── staging/
│   │   ├── sources.yml
│   │   ├── stg_abundance.sql
│   │   ├── stg_allrawdata.sql
│   │   ├── stg_biomass.sql
│   │   ├── stg_citation1.sql
│   │   ├── stg_contacts.sql
│   │   ├── stg_curation.sql
│   │   ├── stg_datasets.sql
│   │   ├── stg_methods.sql
│   │   ├── stg_samples.sql
│   │   ├── stg_site.sql
│   │   ├── stg_species.sql
│   │   └── stg_speciesspare.sql
│   └── marts/
│       ├── dim_study.sql
│       ├── dim_taxon.sql
│       ├── dim_sample.sql
│       ├── dim_location.sql
│       ├── dim_date.sql
│       ├── fct_observations.sql
│       ├── mart_geographic_coverage.sql
│       ├── mart_temporal_patterns.sql
│       ├── mart_sampling_effort.sql
│       └── schema.yml
├── seeds/
├── snapshots/
├── tests/
├── biotime_analytics.ipynb
├── dbt_project.yml
├── packages.yml
└── .gitignore

SQL_queries/
LICENSE
README.md
```

The repository contains the SQL transformation logic, data quality tests, analytical models, Python notebook and project documentation.

The original database dump and large CSV exports are intended to be obtained separately from the original data provider.

---

## 19. Reproducing the Project

### Prerequisites

- Access to the BioTIME 2.0 relational database
- MariaDB
- DBeaver or an equivalent database management tool
- Snowflake account
- Snowflake-compatible dbt environment
- Snowflake Notebook environment
- Snowpark, Pandas, NumPy and Plotly

### Step 1 – Source Database

Download the original BioTIME 2.0 SQL dump and import it into MariaDB.

Explore the database and validate the original table structures and record counts.

### Step 2 – Data Ingestion

Export the source tables as UTF-8 CSV files.

Create the required Snowflake database, warehouse, internal stage, file format and RAW tables.

Upload the CSV files and load the data using COPY INTO.

### Step 3 – dbt Transformation

Configure the dbt environment to access the Snowflake source database.

Execute the staging models:

```bash
dbt run --select path:models/staging
```

Execute the dimensional and analytical models:

```bash
dbt run --select path:models/marts
```

Execute the automated data quality tests:

```bash
dbt test
```

### Step 4 – Exploratory Data Analysis

Open `biotime_analytics.ipynb` in Snowflake.

Select the appropriate warehouse, database and schema.

Execute the notebook cells sequentially to load the analytical datasets and generate the visualizations.

The database and schema configuration must correspond to the actual dbt target environment.

---

## 20. Project Outcomes

The project successfully demonstrates the implementation of an end-to-end data engineering and exploratory analytics workflow for a large scientific dataset.

### Technical Achievements

- Migration of more than 12 million relational database records
- Successful source-to-target record count validation
- Implementation of a layered data warehouse architecture
- Development of 12 staging models
- Development of five dimension tables and one fact table
- Deterministic surrogate key generation
- Automated structural data quality testing
- Development of three analytical data marts
- Integration of Snowflake and Python
- Interactive exploratory biodiversity visualization

### Scientific Achievements

- Investigation of global biodiversity data coverage
- Comparison of ecological realms
- Exploration of temporal taxonomic richness patterns
- Assessment of contributing study coverage
- Exploration of sampling effort and observed species-level richness
- Identification and documentation of important ecological data limitations

The project demonstrates how modern data engineering technologies can support the preparation and exploration of complex environmental datasets.

---

## 21. Future Improvements

Potential extensions of the project include:

- Automated ingestion of future BioTIME releases
- Incremental dbt models
- Persistent data quality and ingestion monitoring
- Additional dbt documentation and model-level tests
- Standardized sampling effort calculations
- Equal-area spatial aggregation
- Study-specific biodiversity trend analysis
- Rarefaction and sampling standardization
- Shannon and Simpson diversity indices where appropriate
- Analysis of taxonomic turnover and community composition
- Integration of environmental and climate datasets
- Advanced statistical modeling of biodiversity change
- Development of a publicly accessible interactive dashboard

These extensions would provide a foundation for more advanced ecological and environmental research.

---

## 22. Data Source and Attribution

This project is based on the BioTIME 2.0 database.

BioTIME is a global database of ecological assemblage time series that provides biodiversity observations across different ecosystems, geographic regions and taxonomic groups.

**Official website:** https://biotime.st-andrews.ac.uk/

All credit for the original scientific data belongs to the BioTIME research team and the contributing data providers.

The original BioTIME 2.0 publication and relevant study-level references should be cited when using the underlying data.

The project repository focuses on independently developed data engineering workflows, analytical models and exploratory visualizations.

The original source data remain subject to their respective licenses and data provider permissions.

---

## 23. Author

**Dr. Johannes Baltzer**

Biologist | Data Engineering | Data Analytics | Environmental Data Science

This project combines my scientific background in biology with practical experience in relational databases, SQL, cloud data warehousing, dimensional data modeling, automated data quality testing and Python-based analytics.

My professional interests include:

- Environmental Data Science
- Biodiversity Informatics
- Ecological Data Analysis
- Data Engineering
- Scientific Data Management
- Reproducible Research
- Environmental Monitoring

---

## 24. Conclusion

BioTIME Analytics demonstrates how a large and complex ecological source database can be transformed into a structured, validated and analytics-ready data warehouse.

By combining MariaDB, Snowflake, dbt and Python, the project establishes a reproducible workflow that connects scientific source data with modern analytical technologies.

The project emphasizes both technical implementation and scientific responsibility, recognizing that reliable environmental data analysis requires robust data engineering, transparent methodologies and careful interpretation of ecological observations.