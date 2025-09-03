-- 使用数据库
USE offline_db1;

-- ATM: 计算过去一天ATM取款金额分布
CREATE TABLE IF NOT EXISTS atm_amount (
    time_stamp string,
    amountLevel string,
    total int
)
PARTITIONED BY (year int, month int, day int)
ROW FORMAT DELIMITED FIELDS TERMINATED BY ','
STORED AS TEXTFILE;

-- ATM: 计算过去一天ATM取款地点分布情况
CREATE TABLE IF NOT EXISTS ATM_PROVINCE (
    time_stamp string,
    province string,
    transcation_numbers int,
    sum_amount bigint
)
PARTITIONED BY (year int, month int, day int)
ROW FORMAT DELIMITED FIELDS TERMINATED BY ','
STORED AS TEXTFILE;

-- 外汇: 计算过去一天外汇买入目的占比
CREATE TABLE IF NOT EXISTS fx_purpose (
    time_stamp string,
    purpose string,
    total int
)
PARTITIONED BY (year int, month int, day int)
ROW FORMAT DELIMITED FIELDS TERMINATED BY ','
STORED AS TEXTFILE;

-- 外汇: 计算过去一天买入币种占比
CREATE TABLE IF NOT EXISTS fx_kind (
    time_stamp string,
    kind string,
    total int
)
PARTITIONED BY (year int, month int, day int)
ROW FORMAT DELIMITED FIELDS TERMINATED BY ','
STORED AS TEXTFILE;

-- 外汇: 计算过去一天买入年龄段占比
CREATE TABLE IF NOT EXISTS fx_age (
    time_stamp string,
    ageLevel string,
    total int
)
PARTITIONED BY (year int, month int, day int)
ROW FORMAT DELIMITED FIELDS TERMINATED BY ','
STORED AS TEXTFILE;

-- 外汇: 计算过去一天买入地点分布情况
CREATE TABLE IF NOT EXISTS fx_province (
    time_stamp string,
    province string,
    total int
)
PARTITIONED BY (year int, month int, day int)
ROW FORMAT DELIMITED FIELDS TERMINATED BY ','
STORED AS TEXTFILE;

-- ATM: 计算过去一天每分钟的KPI
CREATE TABLE IF NOT EXISTS atm_minute_kpi (
    time_stamp string,
    total_time int,
    total_amount int,
    total int
)
PARTITIONED BY (year int, month int, day int)
ROW FORMAT DELIMITED FIELDS TERMINATED BY ','
STORED AS TEXTFILE;

-- FX: 计算过去一天每分钟的KPI
CREATE TABLE IF NOT EXISTS fx_minute_kpi (
    time_stamp string,
    total_time int,
    total_amount int,
    total int
)
PARTITIONED BY (year int, month int, day int)
ROW FORMAT DELIMITED FIELDS TERMINATED BY ','
STORED AS TEXTFILE;