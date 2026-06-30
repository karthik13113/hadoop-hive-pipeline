CREATE DATABASE IF NOT EXISTS pipeline_db;
USE pipeline_db;

-- Logs table
CREATE EXTERNAL TABLE web_logs (
  log_time STRING,
  ip STRING,
  endpoint STRING,
  status_code INT,
  city STRING
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ' '
LOCATION '/data/raw/logs/';

-- Sensors table
CREATE EXTERNAL TABLE sensor_readings (
  log_time STRING,
  sensor_id STRING,
  temperature INT,
  city STRING
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
LOCATION '/data/raw/sensors/'
TBLPROPERTIES ("skip.header.line.count"="1");

-- Social table (FIXED)
CREATE EXTERNAL TABLE social_posts (
  username STRING,
  post STRING,
  city STRING
)
ROW FORMAT SERDE 'org.apache.hive.hcatalog.data.JsonSerDe'
LOCATION '/data/raw/social/';