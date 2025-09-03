
# Sqoop 导出 Hive 数据到 MySQL

本项目用于将 Hive 的离线/实时计算结果通过 **Sqoop** 导出到 MySQL。
数据分为两类：

* **实时数据表**（如每分钟交易金额/次数）
* **离线数据表**（如过去一天的分布统计）

---

## 1、在 MySQL 中创建表

执行 `tables.sql` 脚本，创建实时表和离线表：

```bash
mysql -u root -p bank_alarm < tables.sql
```

> `tables.sql` 中已包含 `atm_amount`、`atm_dist_amount`、`fx_dist_province`、`fx_minute_kpi` 等全量建表语句。

示例：

```sql
CREATE TABLE `atm_dist_amount`  (
  `time_stamp` varchar(20) NULL COMMENT '时间戳，年月日',
  `amountLevel` varchar(20) NULL COMMENT '交易金额分布',
  `total` bigint NULL COMMENT '总交易单号数'
) ENGINE = InnoDB COMMENT = 'ATM交易金额分布离线表';
```

---

## 2、Sqoop 导出示例

### 2.1 ATM：过去一天取款金额分布

Hive 表：`atm_amount` → MySQL 表：`atm_dist_amount`

```bash
bin/sqoop export \
  --connect "jdbc:mysql://192.168.98.1:3306/bank_alarm?serverTimezone=UTC" \
  --username root --password root \
  --table atm_dist_amount \
  --fields-terminated-by ',' \
  --columns "time_stamp,amountLevel,total" \
  --export-dir "/user/hive/warehouse/offline_offline_db1.db/atm_amount/year=2024/month=6/day=6"
```

### 2.2 ATM：过去一天取款地点分布

Hive 表：`atm_province` → MySQL 表：`atm_dist_province`

```bash
bin/sqoop export \
  --connect "jdbc:mysql://192.168.98.1:3306/bank_alarm?serverTimezone=UTC" \
  --username root --password root \
  --table atm_dist_province \
  --fields-terminated-by ',' \
  --columns "time_stamp,province,transcation_times,sum_amount" \
  --export-dir "/user/hive/warehouse/offline_offline_db1.db/atm_province/year=2024/month=6/day=6"
```

### 2.3 外汇：过去一天买入目的分布

Hive 表：`fx_purpose` → MySQL 表：`fx_dist_purpose`

```bash
bin/sqoop export \
  --connect "jdbc:mysql://192.168.98.1:3306/bank_alarm?serverTimezone=UTC" \
  --username root --password root \
  --table fx_dist_purpose \
  --fields-terminated-by ',' \
  --columns "time_stamp,purpose,total" \
  --export-dir "/user/hive/warehouse/offline_db1.db/fx_purpose/year=2024/month=6/day=6"
```

其余任务（`fx_kind`、`fx_age`、`fx_province`、`atm_minute_kpi`、`fx_minute_kpi`）执行方式类似。

---

## 3、数据库连接 URL

根据 MySQL 版本不同，URL 配置有所区别：

* MySQL 5：

  ```
  jdbc:mysql://192.168.98.1:3306/bank_alarm?useUnicode=true&characterEncoding=utf-8
  ```
* MySQL 8：

  ```
  jdbc:mysql://192.168.98.1:3306/bank_alarm?serverTimezone=UTC
  ```

---

## 4、注意事项

* **必须添加 `--columns`** 参数，确保字段与 MySQL 一一对应，避免错位。
* `--export-dir` 路径需与 Hive 表的 **分区路径** 对应，例如：

  ```
  year=2024/month=6/day=6
  ```
* 推荐将 `sqoop_export.sh` 脚本参数化，支持传入日期。

---

## 5、错误处理

### 常见错误

```
ERROR tool.ExportTool: Error during export: 
java.lang.RuntimeException: Can't parse input data: '上海市'
```

**原因**：字段错位，导致字符串被解析成数字。
**解决方案**：增加 `--columns` 参数。

示例：

```bash
--columns "time_stamp,province,transcation_times,sum_amount"
```

---

## 6、日志格式说明

### 6.1 性能日志

样例：

```
Performancelog,ATM001_91974652079200,ATM001,20210224111241153,ATMEntry,normal
```

字段说明：

| 字段    | 说明                   |
| ----- | -------------------- |
| 日志标识  | 固定为 `Performancelog` |
| 全局流水号 | 全链路唯一标识              |
| 交易号   | 交易代号，如 `ATM001`      |
| 时间戳   | 毫秒级时间戳               |
| 节点名称  | 日志记录节点               |
| 方向    | normal / reverse     |

---

### 6.2 业务日志（ATM 取款）

样例：

```
BusinesslogATM,ATM001_91974652079200,ATM001,20210224111241154,省份=四川省,性别=女,年龄=38,金额=900
```

说明：字段以 **键值对** 表示，支持动态扩展，如“设备类型”“交易渠道”等。

---

### 6.3 业务日志（外汇交易）

样例：

```
BusinesslogFX,FX001_92401460166400,FX001,20210224111947795,省份=湖北省,货币种类=加拿大元,换汇目的=旅游,金额=5400,年龄=56
```
