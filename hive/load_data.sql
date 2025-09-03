-- 使用数据库
USE offline_db1;

-- 假设变量已被正确设置
-- SET yesterday=2024-05-26;
-- SET year=2024;
-- SET month=05;
-- SET day=26;

-- 将ATM离线处理结果加载到Hive表
LOAD DATA INPATH '/flume/pureData/FilterData/2024-05-26/ATMData/part-*'
INTO TABLE atm_rating
PARTITION (year=2024, month=5, day=26);

-- 将FX离线处理结果加载到Hive表
LOAD DATA INPATH '/flume/pureData/FilterData/2024-05-26/FXData/part-*'
INTO TABLE fx_rating
PARTITION (year=2024, month=5, day=26);