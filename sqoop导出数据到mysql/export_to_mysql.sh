#!/bin/bash
# =========================================
# Sqoop Export Script
# 功能：将 Hive 离线/实时计算结果导出到 MySQL
# 数据库：bank_alarm
# 说明：
#   - 强烈建议使用 --columns 防止字段错位
#   - 日期使用变量 YEAR/MONTH/DAY 组装分区路径
#   - 固定示例（不要动）：year=2024/month=6/day=6
# =========================================

# ---------- 1) 基础配置 ----------
MYSQL_HOST="192.168.98.1"
MYSQL_PORT="3306"
MYSQL_DB="bank_alarm"
MYSQL_USER="root"
MYSQL_PASS="root"

# MySQL 连接串（MySQL 8 默认）
# MySQL 5 可改为：?useUnicode=true&characterEncoding=utf-8
MYSQL_URL="jdbc:mysql://${MYSQL_HOST}:${MYSQL_PORT}/${MYSQL_DB}?serverTimezone=UTC"

# Sqoop 命令（从 PATH 找，不需要写绝对路径；如需固定路径，可改为 /opt/sqoop/bin/sqoop）
SQOOP="${SQOOP:-sqoop}"

# HDFS/Hive 仓库路径（按你环境修改）
HIVE_WAREHOUSE="/user/hive/warehouse"
HIVE_DB_NAME="offline_db1.db"
# 如果你的环境里是 offline_offline_db1.db，请改成：
# HIVE_DB_NAME="offline_offline_db1.db"

HIVE_DB_PATH="${HIVE_WAREHOUSE}/${HIVE_DB_NAME}"

# 导出并发度
NUM_MAPPERS="${NUM_MAPPERS:-1}"

# ---------- 2) 日期变量（默认示例值，可通过环境变量覆盖） ----------
# 固定示例：year=2024/month=6/day=6
YEAR="${YEAR:-2024}"
MONTH="${MONTH:-6}"
DAY="${DAY:-6}"

# 组装分区路径（如果你的分区是 06/09 这种零填充，请自行保持零填充）
PARTITION_PATH="year=${YEAR}/month=${MONTH}/day=${DAY}"

# 自动获取日期(前一天) - Linux GNU date：
# YESTERDAY=$(date -d "yesterday" +%Y-%m-%d)
# YEAR=$(echo "$YESTERDAY" | cut -d'-' -f1)
# MONTH=$(echo "$YESTERDAY" | cut -d'-' -f2 | sed 's/^0*//')
# DAY=$(echo "$YESTERDAY" | cut -d'-' -f3 | sed 's/^0*//')
#
# 自动获取日期(前一天) - macOS BSD date：
# YESTERDAY=$(date -v -1d +%Y-%m-%d)
# YEAR=$(echo "$YESTERDAY" | cut -d'-' -f1)
# MONTH=$(echo "$YESTERDAY" | cut -d'-' -f2 | sed 's/^0*//')
# DAY=$(echo "$YESTERDAY" | cut -d'-' -f3 | sed 's/^0*//')

echo "Using partition: ${PARTITION_PATH}"

# ---------- 3) 通用导出函数 ----------
export_table () {
  local TABLE_NAME="$1"     # MySQL 目标表
  local COLUMNS="$2"        # 导出的列顺序（与 MySQL 列一一对应，防止错位）
  local EXPORT_DIR="$3"     # HDFS/Hive 数据路径

  echo "👉 Exporting to MySQL table: ${TABLE_NAME}"
  echo "   Columns: ${COLUMNS}"
  echo "   Export dir: ${EXPORT_DIR}"

  "${SQOOP}" export \
    --connect "${MYSQL_URL}" \
    --username "${MYSQL_USER}" \
    --password "${MYSQL_PASS}" \
    --table "${TABLE_NAME}" \
    --fields-terminated-by ',' \
    --columns "${COLUMNS}" \
    --export-dir "${EXPORT_DIR}" \
    --input-null-string '\\N' \
    --input-null-non-string '\\N' \
    --num-mappers "${NUM_MAPPERS}" \
    --batch

  if [ $? -eq 0 ]; then
    echo "✅ ${TABLE_NAME} 导出成功"
  else
    echo "❌ ${TABLE_NAME} 导出失败，请检查日志（注意列顺序是否与 --columns 匹配）"
  fi
  echo "--------------------------------------"
}

# ---------- 4) 导出任务清单 ----------
# 备注：下方每个任务都保留 Hive 源表 / MySQL 目标表 信息
#       分区目录统一使用 ${PARTITION_PATH}（示例为 year=2024/month=6/day=6）

# ATM 过去一天取款金额分布
# Hive 源表：atm_amount   -> MySQL 目标表：atm_dist_amount
export_table "atm_dist_amount" \
  "time_stamp,amountLevel,total" \
  "${HIVE_DB_PATH}/atm_amount/${PARTITION_PATH}"

# ATM 过去一天取款地点分布
# Hive 源表：atm_province -> MySQL 目标表：atm_dist_province
export_table "atm_dist_province" \
  "time_stamp,province,transcation_times,sum_amount" \
  "${HIVE_DB_PATH}/atm_province/${PARTITION_PATH}"

# FX 过去一天买入目的分布
# Hive 源表：fx_purpose   -> MySQL 目标表：fx_dist_purpose
export_table "fx_dist_purpose" \
  "time_stamp,purpose,total" \
  "${HIVE_DB_PATH}/fx_purpose/${PARTITION_PATH}"

# FX 过去一天买入币种分布
# Hive 源表：fx_kind      -> MySQL 目标表：fx_dist_kind
export_table "fx_dist_kind" \
  "time_stamp,kind,total" \
  "${HIVE_DB_PATH}/fx_kind/${PARTITION_PATH}"

# FX 过去一天买入年龄段分布
# Hive 源表：fx_age       -> MySQL 目标表：fx_dist_age
export_table "fx_dist_age" \
  "time_stamp,ageLevel,total" \
  "${HIVE_DB_PATH}/fx_age/${PARTITION_PATH}"

# FX 过去一天买入地点分布
# Hive 源表：fx_province  -> MySQL 目标表：fx_dist_province
export_table "fx_dist_province" \
  "time_stamp,province,total" \
  "${HIVE_DB_PATH}/fx_province/${PARTITION_PATH}"

# ATM 每分钟 KPI
# Hive 源表：atm_minute_kpi -> MySQL 目标表：atm_minute_kpi
export_table "atm_minute_kpi" \
  "time_stamp,total_time,total_amount,total" \
  "${HIVE_DB_PATH}/atm_minute_kpi/${PARTITION_PATH}"

# FX 每分钟 KPI
# Hive 源表：fx_minute_kpi  -> MySQL 目标表：fx_minute_kpi
export_table "fx_minute_kpi" \
  "time_stamp,total_time,total_amount,total" \
  "${HIVE_DB_PATH}/fx_minute_kpi/${PARTITION_PATH}"
