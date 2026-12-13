CREATE CATALOG IF NOT EXISTS banking_analytics;
CREATE SCHEMA IF NOT EXISTS banking_analytics.bronze;


CREATE VOLUME IF NOT EXISTS banking_analytics.bronze.raw_files
COMMENT 'Raw .txt drops before bronze/silver parsing';


DROP TABLE IF EXISTS banking_analytics.bronze.ingestion_control;
CREATE TABLE IF NOT EXISTS banking_analytics.bronze.ingestion_control
(
    source_delivery_key STRING,
    source_file STRING,
    source_delivery_date DATE,
    batch_id STRING,
    run_id STRING,
    run_number INT,
    status STRING,
    ingestion_started_at TIMESTAMP,
    ingestion_completed_at TIMESTAMP,
    error_message STRING
)
USING DELTA;