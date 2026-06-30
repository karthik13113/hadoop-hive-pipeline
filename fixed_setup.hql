CREATE DATABASE IF NOT EXISTS pipeline_db;
USE pipeline_db;

-- ══════════════════════════════════════════════════════
-- TABLE 1: Web server logs (FIXED RegEx SerDe)
-- ══════════════════════════════════════════════════════
DROP TABLE IF EXISTS web_logs;
CREATE EXTERNAL TABLE IF NOT EXISTS web_logs (
  ip          STRING,
  log_time    STRING,
  method      STRING,
  endpoint    STRING,
  status_code INT,
  bytes       INT
)
ROW FORMAT SERDE 'org.apache.hadoop.hive.serde2.RegexSerDe'
WITH SERDEPROPERTIES (
  "input.regex" = "([\\d.]+) [^ ]+ [^ ]+ \\[([^\\]]+)\\] \"([A-Z]+) ([^ ]+) [^\"]*\" ([\\d]+) ([\\d]+)"
)
STORED AS TEXTFILE
LOCATION '/data/raw/logs/';

-- ══════════════════════════════════════════════════════
-- TABLE 2: IoT sensor readings  (CSV)
-- ══════════════════════════════════════════════════════
DROP TABLE IF EXISTS sensor_readings;
CREATE EXTERNAL TABLE IF NOT EXISTS sensor_readings (
  sensor_id   STRING,
  ts          STRING,
  temperature DOUBLE,
  humidity    DOUBLE,
  location    STRING
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
STORED AS TEXTFILE
LOCATION '/data/raw/sensors/'
TBLPROPERTIES ("skip.header.line.count"="1");

-- ══════════════════════════════════════════════════════
-- TABLE 3: Social media posts  (JSON Lines)
-- ══════════════════════════════════════════════════════
DROP TABLE IF EXISTS social_posts;
CREATE EXTERNAL TABLE IF NOT EXISTS social_posts (
  post_id   STRING,
  ts        STRING,
  user_id   STRING,
  topic     STRING,
  likes     INT,
  retweets  INT,
  sentiment STRING
)
ROW FORMAT SERDE 'org.apache.hive.ql.io.parquet.serde.ParquetHiveSerDe'
STORED AS INPUTFORMAT 'org.apache.hadoop.hive.ql.io.parquet.MapredParquetInputFormat'
OUTPUTFORMAT 'org.apache.hadoop.hive.ql.io.parquet.MapredParquetOutputFormat'
LOCATION '/data/raw/social/';