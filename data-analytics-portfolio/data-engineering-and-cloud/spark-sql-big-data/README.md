# Big Data Processing with PySpark and Spark SQL

Distributed data processing on Databricks: reading big data file formats, aggregating with the DataFrame API, and analyzing flight delays with Spark SQL and window functions.

*Course:* CS 624 Data Analytics and Big Data, Old Dominion University (Summer 2026).

## Notebooks

| Notebook | What it does |
| --- | --- |
| [01_big_data_file_formats.ipynb](01_big_data_file_formats.ipynb) | Loads the same kind of data from three columnar and row-based big data formats: **Parquet**, **Avro** and **ORC** |
| [02_mnm_count_aggregation.ipynb](02_mnm_count_aggregation.ipynb) | A PySpark application that reads a CSV into a Spark DataFrame, then groups, sums and sorts candy counts by state and color, with a filtered view for California |
| [03_spark_sql_flight_delays.ipynb](03_spark_sql_flight_delays.ipynb) | Spark SQL on U.S. flight departure delays: filtering long delays, classifying delays with `CASE`, joining airport codes, and ranking each airport's most-delayed routes with a `dense_rank()` window function |

## Example results
- The longest SFO → Chicago O'Hare delay in the data was **1,638 minutes**.
- Among routes from SEA, SFO and JFK, **SFO → LAX** had the most total delay minutes (40,798), followed by **JFK → LAX** (35,755).

## Data
- [data/](data): the M&M counts file, North American airport codes, and small Parquet, Avro and ORC sample files
- The flight delay file (`departuredelays.csv`, about 33 MB) is too large to store here. It's the public *Learning Spark* sample dataset, available in Databricks at `/databricks-datasets/learning-spark-v2/flights/departuredelays.csv`.

The notebooks read from Databricks FileStore (`dbfs:/FileStore/...`). To rerun them, upload the files in `data/` to your Databricks workspace and update the paths.

## Skills
PySpark DataFrame API · Spark SQL · window functions · Parquet, Avro and ORC formats · Databricks · actions vs. transformations and lazy evaluation

## Tools
Apache Spark · PySpark · Spark SQL · Databricks
