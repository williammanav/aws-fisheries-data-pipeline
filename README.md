# Fisheries Catch Analysis on AWS

A small serverless data pipeline: Parquet files in Amazon S3, table definitions in the AWS Glue Data Catalog, and SQL analysis in Amazon Athena (ap-south-1).

## Architecture

```text
Parquet files -> S3 raw/ -> Glue Data Catalog (Athena DDL) -> Athena
                                                               |-> query results
                                                               '-> S3 curated/area_catch/ (CTAS)
```

## Dataset

Fisheries catch data for 1950-2018, from files that follow Sea Around Us naming (https://www.seaaroundus.org). The data files are not included in this repository.

| File | Table | Rows |
| --- | --- | --- |
| SAU-GLOBAL-1-v48-0.parquet | global_catch | 561,675 |
| SAU-HighSeas-71-v48-0.parquet | high_seas (Pacific, Western Central) | 26,720 |
| SAU-EEZ-242-v48-0.parquet | eez (Fiji) | 27,049 |

## How to reproduce

1. Create an S3 bucket and upload each file to its own folder: `raw/global_catch/`, `raw/high_seas/`, `raw/eez/`.
2. In Athena, set the query result location to `s3://your-bucket/athena-results/`.
3. Run the scripts in `sql/` in order, one statement at a time.

## Validation

| Table | Rows | Million tonnes |
| --- | --- | --- |
| global_catch | 561,675 | 6253.15 |
| high_seas | 26,720 | 17.33 |
| eez | 27,049 | 3.40 |

![Validation](screenshots/05_validation.png)

## Curated layer

`area_catch` combines the EEZ and high seas tables on their shared columns and is written as Parquet. The global table is kept separate to avoid likely double counting.

![CTAS](screenshots/06_create_area_catch.png)

## Findings

**Unreported catch.** The unreported share of global catch was 38.47% in 1950 and 33.99% in 1971.

![Unreported by year](screenshots/07_unreported_by_year.png)

**Top fishing entities, 2018.** China (14.34 million tonnes), Russian Federation (8.25) and Peru (7.83).

![Top entities](screenshots/08_top_entities_2018.png)

**Area and sector.** Subsistence fishing is the largest sector in the Fiji EEZ data (about 2.29 million tonnes, 1950-2018). The high seas data is entirely industrial (about 17.33 million tonnes).

![Area by sector](screenshots/09_area_by_sector.png)

## Challenge

Creating a Glue crawler failed with an "Account is denied access" error. I defined the external tables with Athena DDL instead, which stores them in the Glue Data Catalog.

## Possible next steps

- Run a Glue crawler once account access is available.
- Add a dashboard on top of the query results.
