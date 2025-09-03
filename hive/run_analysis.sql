-- 使用数据库
USE offline_db1;

-- ATM: 计算过去一天ATM取款金额分布
INSERT INTO TABLE atm_amount PARTITION (year=2024, month=5, day=26)
SELECT
    CONCAT('2024', '05', '26'),
    CASE
        WHEN a.amount < 500 THEN '0-500'
        WHEN a.amount >= 500 AND a.amount < 1000 THEN '500-1000'
        WHEN a.amount >= 1000 AND a.amount < 5000 THEN '1000-5000'
        WHEN a.amount >= 5000 THEN '>=5000'
    END AS amountLevel,
    COUNT(*) AS total
FROM atm_rating AS a
WHERE year = 2024 AND month = 5 AND day = 26
GROUP BY
    CASE
        WHEN a.amount < 500 THEN '0-500'
        WHEN a.amount >= 500 AND a.amount < 1000 THEN '500-1000'
        WHEN a.amount >= 1000 AND a.amount < 5000 THEN '1000-5000'
        WHEN a.amount >= 5000 THEN '>=5000'
    END;

-- ATM: 计算过去一天ATM取款地点分布情况
INSERT INTO TABLE ATM_PROVINCE PARTITION (year=2024, month=5, day=26)
SELECT
    CONCAT('2024', '05', '26'),
    province,
    COUNT(*) AS transcation_numbers,
    SUM(amount) AS sum_amount
FROM atm_rating AS a
WHERE year = 2024 AND month = 5 AND day = 26
GROUP BY province;

-- 外汇: 计算过去一天外汇买入目的占比
INSERT INTO TABLE fx_purpose PARTITION (year=2024, month=5, day=26)
SELECT
    CONCAT('2024', '05', '26'),
    purpose,
    COUNT(*) AS total
FROM fx_rating
WHERE year = 2024 AND month = 5 AND day = 26
GROUP BY purpose;

-- 外汇: 计算过去一天买入币种占比
INSERT INTO TABLE fx_kind PARTITION (year=2024, month=5, day=26)
SELECT
    CONCAT('2024', '05', '26'),
    kind,
    COUNT(*) AS total
FROM fx_rating
WHERE year = 2024 AND month = 5 AND day = 26
GROUP BY kind;

-- 外汇: 计算过去一天买入年龄段占比
INSERT INTO TABLE fx_age PARTITION (year=2024, month=5, day=26)
SELECT
    CONCAT('2024', '05', '26'),
    CASE
        WHEN age < 20 THEN '0-20'
        WHEN age >= 20 AND age < 40 THEN '20-40'
        WHEN age >= 40 AND age < 60 THEN '40-60'
        WHEN age >= 60 THEN '>=60'
    END AS ageLevel,
    COUNT(*) AS total
FROM fx_rating
WHERE year = 2024 AND month = 5 AND day = 26
GROUP BY
    CASE
        WHEN age < 20 THEN '0-20'
        WHEN age >= 20 AND age < 40 THEN '20-40'
        WHEN age >= 40 AND age < 60 THEN '40-60'
        WHEN age >= 60 THEN '>=60'
    END;

-- 外汇: 计算过去一天买入地点分布情况
INSERT INTO TABLE fx_province PARTITION (year=2024, month=5, day=26)
SELECT
    CONCAT('2024', '05', '26'),
    province,
    COUNT(*) AS total
FROM fx_rating
WHERE year = 2024 AND month = 5 AND day = 26
GROUP BY province;

-- ATM: 计算过去一天每分钟的KPI
INSERT INTO TABLE atm_minute_kpi PARTITION (year=2024, month=5, day=26)
SELECT
    time_stamp,
    SUM(total_time) AS total_time,
    SUM(amount) AS total_amount,
    COUNT(*) AS total
FROM atm_rating
WHERE year = 2024 AND month = 5 AND day = 26
GROUP BY time_stamp;

-- FX: 计算过去一天每分钟的KPI
INSERT INTO TABLE fx_minute_kpi PARTITION (year=2024, month=5, day=26)
SELECT
    time_stamp,
    SUM(total_time) AS total_time,
    SUM(amount) AS total_amount,
    COUNT(*) AS total
FROM fx_rating
WHERE year = 2024 AND month = 5 AND day = 26
GROUP BY time_stamp;