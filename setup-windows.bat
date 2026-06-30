@echo off
REM Windows batch script to create directory structure for Hadoop-Hive pipeline

cd hadoop-hive-pipeline

REM Create data directories
mkdir data\logs
mkdir data\sensors
mkdir data\social

REM Create other directories
mkdir scripts
mkdir hive
mkdir results

echo.
echo Directory structure created successfully!
echo.
