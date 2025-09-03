SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for atm_amount
-- ----------------------------
DROP TABLE IF EXISTS `atm_amount`;
CREATE TABLE `atm_amount`  (
  `time_stamp` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '时间戳，年月日时分',
  `amount` int(0) NULL DEFAULT NULL COMMENT '每分钟交易金额'
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'ATM每分钟交易金额实时表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for atm_average
-- ----------------------------
DROP TABLE IF EXISTS `atm_average`;
CREATE TABLE `atm_average`  (
  `time_stamp` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '时间戳，年月日时分',
  `average_time` int(0) NULL DEFAULT NULL COMMENT '每分钟总交易时间，单位毫秒'
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'ATM每分钟的总交易时间' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for atm_dist_amount
-- ----------------------------
DROP TABLE IF EXISTS `atm_dist_amount`;
CREATE TABLE `atm_dist_amount`  (
  `time_stamp` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '时间戳，年月日',
  `amountLevel` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '交易金额分布',
  `total` bigint(0) NULL DEFAULT NULL COMMENT '总交易单号数'
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'ATM交易金额分布离线表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for atm_dist_province
-- ----------------------------
DROP TABLE IF EXISTS `atm_dist_province`;
CREATE TABLE `atm_dist_province`  (
  `time_stamp` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '时间戳，年月日',
  `province` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '省份',
  `transcation_times` int(0) NULL DEFAULT NULL COMMENT '交易次数',
  `sum_amount` bigint(0) NULL DEFAULT NULL COMMENT '交易金额总量'
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'ATM交易金额省份分布离线表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for atm_minute_kpi
-- ----------------------------
DROP TABLE IF EXISTS `atm_minute_kpi`;
CREATE TABLE `atm_minute_kpi`  (
  `time_stamp` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '时间戳，年月日时分',
  `total_time` int(0) NULL DEFAULT NULL COMMENT '每分钟 所有交易的交易时间之和',
  `total_amount` int(0) NULL DEFAULT NULL COMMENT '每分钟 所有交易的交易金额之和',
  `total` int(0) NULL DEFAULT NULL COMMENT '每分钟 交易量'
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'ATM每分钟的交易时间总和与交易金额总和' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for atm_transcation_times
-- ----------------------------
DROP TABLE IF EXISTS `atm_transcation_times`;
CREATE TABLE `atm_transcation_times`  (
  `time_stamp` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '时间戳，年月日时分',
  `transcation_times` int(0) NULL DEFAULT NULL COMMENT '每分钟交易次数'
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'ATM每分钟交易次数实时表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for fx_amount
-- ----------------------------
DROP TABLE IF EXISTS `fx_amount`;
CREATE TABLE `fx_amount`  (
  `time_stamp` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '时间戳，年月日时分',
  `amount` int(0) NULL DEFAULT NULL COMMENT '每分钟交易金额总和'
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'FX每分钟交易金额总和' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for fx_average
-- ----------------------------
DROP TABLE IF EXISTS `fx_average`;
CREATE TABLE `fx_average`  (
  `time_stamp` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '时间戳，年月日时分',
  `average_time` int(0) NULL DEFAULT NULL COMMENT '每分钟总交易时间'
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'FX每分钟交易总时间实时表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for fx_dist_age
-- ----------------------------
DROP TABLE IF EXISTS `fx_dist_age`;
CREATE TABLE `fx_dist_age`  (
  `time_stamp` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '时间戳，年月日',
  `ageLevel` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '年龄分布',
  `total` int(0) NULL DEFAULT NULL COMMENT '总交易金额'
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'FX交易金额年龄分布离线表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for fx_dist_kind
-- ----------------------------
DROP TABLE IF EXISTS `fx_dist_kind`;
CREATE TABLE `fx_dist_kind`  (
  `time_stamp` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '时间戳，年月日',
  `kind` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '交易类型',
  `total` int(0) NULL DEFAULT NULL COMMENT '总交易金额'
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'FX交易金额种类分布离线表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for fx_dist_province
-- ----------------------------
DROP TABLE IF EXISTS `fx_dist_province`;
CREATE TABLE `fx_dist_province`  (
  `time_stamp` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '时间戳，年月日',
  `province` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '省份',
  `total` int(0) NULL DEFAULT NULL COMMENT '交易总金额'
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'FX交易金额省份分布离线表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for fx_dist_purpose
-- ----------------------------
DROP TABLE IF EXISTS `fx_dist_purpose`;
CREATE TABLE `fx_dist_purpose`  (
  `time_stamp` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '时间戳，年月日',
  `purpose` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '交易目的',
  `total` int(0) NULL DEFAULT NULL COMMENT '交易总金额'
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'FX交易金额目的分布离线表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for fx_minute_kpi
-- ----------------------------
DROP TABLE IF EXISTS `fx_minute_kpi`;
CREATE TABLE `fx_minute_kpi`  (
  `time_stamp` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '时间戳，年月日时分',
  `total_time` int(0) NULL DEFAULT NULL COMMENT '每分钟 所有交易的交易时间之和',
  `total_amount` int(0) NULL DEFAULT NULL COMMENT '每分钟 所有交易的交易金额之和',
  `total` int(0) NULL DEFAULT NULL COMMENT '每分钟 交易量'
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'FX每分钟交易金额和交易总时间表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for fx_transcation_times
-- ----------------------------
DROP TABLE IF EXISTS `fx_transcation_times`;
CREATE TABLE `fx_transcation_times`  (
  `time_stamp` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '时间戳，年月日时分',
  `transcation_times` int(0) NULL DEFAULT NULL COMMENT '每分钟交易次数'
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'FX每分钟交易次数实时表' ROW_FORMAT = Dynamic;