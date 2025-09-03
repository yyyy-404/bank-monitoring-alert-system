银行监控故障告警系统 - Hive 分析处理指南

> 本指南详细说明了如何使用 Hive 对 Spark 处理后的银行交易数据进行离线分析。

---

## 一、SQL 文件作用说明

本项目包含四个核心的 Hive SQL 脚本，它们分工明确，共同完成数据仓库的构建与分析。

### 1. `create_tables.sql`
*   **作用**：创建用于存储原始数据的数据库和分区表。
    *   `offline_db1`：创建名为 `offline_db1` 的数据库。
    *   `atm_rating`：在数据库中创建 ATM 交易的原始数据表。
    *   `fx_rating`：在数据库中创建外汇交易的原始数据表。

### 2. `create_analysis_tables.sql`
*   **作用**：创建用于存储分析结果的汇总表（DWS层）。
    *   创建一系列表，如 `atm_amount` (金额分布), `ATM_PROVINCE` (地点分布), `fx_purpose` (目的占比) 等，用于存放聚合后的业务指标。

### 3. `load_data.sql`
*   **作用**：将 Spark 离线处理后存储在 HDFS 上的数据，加载到 Hive 的原始表中。
    *   使用 `LOAD DATA INPATH` 命令，将 HDFS 上的数据文件加载到 `atm_rating` 和 `fx_rating` 表的对应分区中。

### 4. `run_analysis.sql`
*   **作用**：执行核心分析逻辑，计算业务指标。
    *   包含多个 `INSERT INTO` 语句，对 `atm_rating` 和 `fx_rating` 表中的数据进行聚合计算（如分组、求和、计数），并将结果存入对应的分析结果表。

---

## 二、SQL 代码与运行验证

### 1. 创建数据库与原始表 (`create_tables.sql`)

```sql
-- 创建数据库
CREATE DATABASE IF NOT EXISTS offline_db1;
USE offline_db1;

-- 创建ATM交易原始表
CREATE TABLE IF NOT EXISTS atm_rating(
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
CREATE TABLE IF NOT EXISTS fx_rating(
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
```

**✅ 运行与验证**：
```bash
# 在Hive命令行中执行
hive -f create_tables.sql

# 验证表是否创建成功
hive -e "USE offline_db1; SHOW TABLES;"
# 输出应包含 atm_rating 和 fx_rating
```

---

### 2. 创建分析结果表 (`create_analysis_tables.sql`)

```sql
-- 使用数据库
USE offline_db1;

-- ATM: 计算过去一天ATM取款金额分布
CREATE TABLE IF NOT EXISTS atm_amount(
    time_stamp string,
    amountLevel string,
    total int
)
PARTITIONED BY (year int, month int, day int)
ROW FORMAT DELIMITED FIELDS TERMINATED BY ','
STORED AS TEXTFILE;

-- ATM: 计算过去一天ATM取款地点分布情况
CREATE TABLE IF NOT EXISTS ATM_PROVINCE(
    time_stamp string,
    province string,
    transcation_numbers int,
    sum_amount bigint
)
PARTITIONED BY (year int, month int, day int)
ROW FORMAT DELIMITED FIELDS TERMINATED BY ','
STORED AS TEXTFILE;

-- 外汇: 计算过去一天外汇买入目的占比
CREATE TABLE IF NOT EXISTS fx_purpose(
    time_stamp string,
    purpose string,
    total int
)
PARTITIONED BY (year int, month int, day int)
ROW FORMAT DELIMITED FIELDS TERMINATED BY ','
STORED AS TEXTFILE;

-- 外汇: 计算过去一天买入币种占比
CREATE TABLE IF NOT EXISTS fx_kind(
    time_stamp string,
    kind string,
    total int
)
PARTITIONED BY (year int, month int, day int)
ROW FORMAT DELIMITED FIELDS TERMINATED BY ','
STORED AS TEXTFILE;

-- 外汇: 计算过去一天买入年龄段占比
CREATE TABLE IF NOT EXISTS fx_age(
    time_stamp string,
    ageLevel string,
    total int
)
PARTITIONED BY (year int, month int, day int)
ROW FORMAT DELIMITED FIELDS TERMINATED BY ','
STORED AS TEXTFILE;

-- 外汇: 计算过去一天买入地点分布情况
CREATE TABLE IF NOT EXISTS fx_province(
    time_stamp string,
    province string,
    total int
)
PARTITIONED BY (year int, month int, day int)
ROW FORMAT DELIMITED FIELDS TERMINATED BY ','
STORED AS TEXTFILE;

-- ATM: 计算过去一天每分钟的kpi
CREATE TABLE IF NOT EXISTS atm_minute_kpi(
    time_stamp string,
    total_time int,
    total_amount int,
    total int
)
PARTITIONED BY (year int, month int, day int)
ROW FORMAT DELIMITED FIELDS TERMINATED BY ','
STORED AS TEXTFILE;

-- FX: 计算过去一天每分钟的kpi
CREATE TABLE IF NOT EXISTS fx_minute_kpi(
    time_stamp string,
    total_time int,
    total_amount int,
    total int
)
PARTITIONED BY (year int, month int, day int)
ROW FORMAT DELIMITED FIELDS TERMINATED BY ','
STORED AS TEXTFILE;
```

**✅ 运行与验证**：
```bash
# 在Hive命令行中执行
hive -f create_analysis_tables.sql

# 验证表是否创建成功
hive -e "USE offline_db1; SHOW TABLES;"
# 输出应看到所有分析结果表，如 atm_amount, fx_purpose 等
```

---

### 3. 加载数据到 Hive (`load_data.sql`)

> **注意**：请将 `${yesterday}`, `${year}`, `${month}`, `${day}` 替换为实际的日期。

```sql
-- 使用数据库
USE offline_db1;

-- 将ATM离线处理结果加载到Hive表
LOAD DATA INPATH '/flume/pureData/FilterData/2024-05-26/ATMData/part-*'
INTO TABLE atm_rating
PARTITION (year=2024, month=5, day=26);

-- 将FX离线处理结果加载到Hive表
LOAD DATA INPATH '/flume/pureData/FilterData/2024-05-26/FXData/part-*'
INTO TABLE fx_rating
PARTITION (year=2024, month=5, day=26);
```

**✅ 运行与验证**：
```bash
# 在Hive命令行中执行 (确保日期已替换)
hive -f load_data.sql

# 验证数据是否加载成功
hive -e "USE offline_db1; SELECT COUNT(*) FROM atm_rating WHERE year=2024 AND month=5 AND day=26;"
# 输出应大于0
```

---

### 4. 执行分析查询 (`run_analysis.sql`)

> **注意**：请将 `INSERT INTO` 语句中的分区值（如 `year='2024',month='05',day='26'`）替换为与 `load_data.sql` 中一致的实际日期。

```sql
-- 使用数据库
USE offline_db1;

-- ATM: 计算过去一天ATM取款金额分布
INSERT INTO TABLE atm_amount PARTITION (year=2024, month=5, day=26)
SELECT
    CONCAT(year, month, day),
    CASE
        WHEN a.amount < 500 THEN '0-500'
        WHEN a.amount >= 500 AND a.amount < 1000 THEN '500-1000'
        WHEN a.amount >= 1000 AND a.amount < 5000 THEN '1000-5000'
        WHEN a.amount >= 5000 THEN '>=5000'
    END AS amountLevel,
    COUNT(*) AS total
FROM atm_rating AS a
WHERE year=2024 AND month=5 AND day=26
GROUP BY year, month, day,
    CASE
        WHEN a.amount < 500 THEN '0-500'
        WHEN a.amount >= 500 AND a.amount < 1000 THEN '500-1000'
        WHEN a.amount >= 1000 AND a.amount < 5000 THEN '1000-5000'
        WHEN a.amount >= 5000 THEN '>=5000'
    END;

-- ATM: 计算过去一天ATM取款地点分布情况
INSERT INTO TABLE ATM_PROVINCE PARTITION (year=2024, month=5, day=26)
SELECT
    CONCAT(year, month, day),
    province,
    COUNT(*) AS transcation_numbers,
    SUM(amount) AS sum_amount
FROM atm_rating AS a
WHERE year=2024 AND month=5 AND day=26
GROUP BY year, month, day, province;

-- 外汇: 计算过去一天外汇买入目的占比
INSERT INTO TABLE fx_purpose PARTITION (year=2024, month=5, day=26)
SELECT
    CONCAT('2024','05','26'),
    purpose,
    COUNT(*) AS total
FROM fx_rating
WHERE year=2024 AND month=5 AND day=26
GROUP BY year, month, day, purpose;

-- 外汇: 计算过去一天买入币种占比
INSERT INTO TABLE fx_kind PARTITION (year=2024, month=5, day=26)
SELECT
    CONCAT(year, month, day),
    kind,
    COUNT(*) AS total
FROM fx_rating
WHERE year=2024 AND month=5 AND day=26
GROUP BY year, month, day, kind;

-- 外汇: 计算过去一天买入年龄段占比
INSERT INTO TABLE fx_age PARTITION (year=2024, month=5, day=26)
SELECT
    CONCAT(year, month, day),
    CASE
        WHEN age < 20 THEN '0-20'
        WHEN age >= 20 AND age < 40 THEN '20-40'
        WHEN age >= 40 AND age < 60 THEN '40-60'
        WHEN age >= 60 THEN '>=60'
    END AS ageLevel,
    COUNT(*) AS total
FROM fx_rating
WHERE year=2024 AND month=5 AND day=26
GROUP BY year, month, day,
    CASE
        WHEN age < 20 THEN '0-20'
        WHEN age >= 20 AND age < 40 THEN '20-40'
        WHEN age >= 40 AND age < 60 THEN '40-60'
        WHEN age >= 60 THEN '>=60'
    END;

-- 外汇: 计算过去一天买入地点分布情况
INSERT INTO TABLE fx_province PARTITION (year=2024, month=5, day=26)
SELECT
    CONCAT('2024','05','26'),
    province,
    COUNT(*) AS total
FROM fx_rating
WHERE year=2024 AND month=5 AND day=26
GROUP BY '2024','05','26', province;

-- ATM: 计算过去一天每分钟的kpi
INSERT INTO TABLE atm_minute_kpi PARTITION (year=2024, month=5, day=26)
SELECT
    time_stamp,
    SUM(total_time) AS total_time,
    SUM(amount) AS total_amount,
    COUNT(*) AS total
FROM atm_rating
WHERE year=2024 AND month=5 AND day=26
GROUP BY time_stamp;

-- FX: 计算过去一天每分钟的kpi
INSERT INTO TABLE fx_minute_kpi PARTITION (year=2024, month=5, day=26)
SELECT
    time_stamp,
    SUM(total_time) AS total_time,
    SUM(amount) AS total_amount,
    COUNT(*) AS total
FROM fx_rating
WHERE year=2024 AND month=5 AND day=26
GROUP BY time_stamp;
```

**✅ 运行与验证**：
```bash
# 在Hive命令行中执行 (确保日期已替换)
hive -f run_analysis.sql

# 验证分析结果
hive -e "USE offline_db1; SELECT * FROM atm_amount WHERE year=2024 AND month=5 AND day=26 LIMIT 5;"
# 观察输出数据是否符合预期
```
