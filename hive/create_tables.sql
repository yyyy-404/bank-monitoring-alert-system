-- 创建数据库
CREATE DATABASE IF NOT EXISTS offline_db1;

-- 使用数据库
USE offline_db1;

-- 创建ATM交易原始表
CREATE TABLE IF NOT EXISTS atm_rating (
    UUID string,
    total_time int,
    time_stamp string,
    province string,
    gender string,
    age int,
    amount int
)
PARTITIONED BY (year int, month int, day int)
ROW FORMAT DELIMITED FIELDS TERMINATED BY ','
STORED AS TEXTFILE
LOCATION '/flume/pureData/ATMPureData1';

-- 创建外汇交易原始表
CREATE TABLE IF NOT EXISTS fx_rating (
    UUID string,
    total_time int,
    time_stamp string,
    province string,
    kind string,
    purpose string,
    amount int,
    age int
)
PARTITIONED BY (year int, month int, day int)
ROW FORMAT DELIMITED FIELDS TERMINATED BY ','
STORED AS TEXTFILE
LOCATION '/flume/pureData/FXPureData1';