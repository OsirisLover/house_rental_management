/*
 Navicat Premium Data Transfer

 Source Server         : hjt1
 Source Server Type    : MySQL
 Source Server Version : 80039
 Source Host           : localhost:3306
 Source Schema         : db

 Target Server Type    : MySQL
 Target Server Version : 80039
 File Encoding         : 65001

 Date: 26/11/2025 11:13:01
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for flyway_schema_history
-- ----------------------------
DROP TABLE IF EXISTS `flyway_schema_history`;
CREATE TABLE `flyway_schema_history`  (
  `installed_rank` int(0) NOT NULL,
  `version` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `description` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `type` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `script` varchar(1000) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `checksum` int(0) NULL DEFAULT NULL,
  `installed_by` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `installed_on` timestamp(0) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `execution_time` int(0) NOT NULL,
  `success` tinyint(1) NOT NULL,
  PRIMARY KEY (`installed_rank`) USING BTREE,
  INDEX `flyway_schema_history_s_idx`(`success`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of flyway_schema_history
-- ----------------------------
INSERT INTO `flyway_schema_history` VALUES (1, '1', '<< Flyway Baseline >>', 'BASELINE', '<< Flyway Baseline >>', NULL, 'root', '2024-03-06 16:31:27', 0, 1);

-- ----------------------------
-- Table structure for houselist
-- ----------------------------
DROP TABLE IF EXISTS `houselist`;
CREATE TABLE `houselist`  (
  `houseid` int(0) NOT NULL AUTO_INCREMENT,
  `address` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `price` double(10, 2) NULL DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `detail` varchar(2048) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `userlist_id` int(0) NULL DEFAULT NULL,
  `userlist_name` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`houseid`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 30 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of houselist
-- ----------------------------
INSERT INTO `houselist` VALUES (17, '东莞市寮步镇锦绣花园56号4楼', 1300.00, '已出租', '1、不能使用灶火。\n2、基本家电齐全，拎包入住。\n3. 有WIFI。有需求请致电13512312312', 31, '张三');
INSERT INTO `houselist` VALUES (20, '茂名市茂南区财富庭院66号1楼', 2700.00, '已出租', '有需求请致电13512312312', 34, '赵六');
INSERT INTO `houselist` VALUES (21, '深圳市盐田区大梅沙66号3楼', 800.00, '已出租', '有需求请致电13512312312', 29, '苏二');
INSERT INTO `houselist` VALUES (23, '东莞市寮步镇绿景公馆2025（南区）', 2000.00, '已出租', '有需求请致电13512312312', NULL, NULL);
INSERT INTO `houselist` VALUES (26, '深圳市盐田区大梅沙96号1楼', 900.00, '未出租', '家电齐全，拎包入住。有需求请致电13512312312', NULL, NULL);
INSERT INTO `houselist` VALUES (27, '广州市白云区紫气居91号3楼', 2100.00, '未出租', '有需求请致电13512312312', NULL, NULL);
INSERT INTO `houselist` VALUES (28, '洛克王国11号1楼', 1111.00, '未出租', '11', NULL, NULL);
INSERT INTO `houselist` VALUES (29, '茂名市', 1223.00, '未出租', '12324', NULL, NULL);
INSERT INTO `houselist` VALUES (30, '深圳市盐田区大梅沙96号1楼', 123.00, '未出租', '134', NULL, NULL);

-- ----------------------------
-- Table structure for paid
-- ----------------------------
DROP TABLE IF EXISTS `paid`;
CREATE TABLE `paid`  (
  `id` int(0) NOT NULL AUTO_INCREMENT,
  `address` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `price` double(10, 2) NULL DEFAULT NULL,
  `date` date NULL DEFAULT NULL,
  `paydate` date NULL DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `userlist_id` int(0) NULL DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `houseid` int(0) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 34 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of paid
-- ----------------------------
INSERT INTO `paid` VALUES (30, '东莞市寮步镇锦绣花园56号4楼', 1300.00, '2024-03-31', '2024-05-01', '张三', 31, '已缴', 17);
INSERT INTO `paid` VALUES (31, '茂名市茂南区财富庭院66号1楼', 900.00, '2025-04-01', NULL, '赵六', 32, '未缴', 20);
INSERT INTO `paid` VALUES (33, '深圳市盐田区大梅沙66号3楼', 800.00, '2025-01-21', NULL, '苏二', 29, '已缴', 21);
INSERT INTO `paid` VALUES (34, '东莞市寮步镇锦绣花园56号4楼', 1300.00, '2025-03-06', NULL, '张三', 31, '已缴', 17);

-- ----------------------------
-- Table structure for schedule
-- ----------------------------
DROP TABLE IF EXISTS `schedule`;
CREATE TABLE `schedule`  (
  `id` int(0) NOT NULL AUTO_INCREMENT,
  `date` date NULL DEFAULT NULL,
  `content` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `time` int(0) NULL DEFAULT NULL COMMENT '公告持续天数',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of schedule
-- ----------------------------
INSERT INTO `schedule` VALUES (6, '2024-04-01', '注意及时缴纳本月房租', 7);
INSERT INTO `schedule` VALUES (8, '2025-04-15', '电梯停止使用一周，敬请见谅。', 7);
INSERT INTO `schedule` VALUES (9, '2024-04-15', '本月还未缴纳月租的租客请注意及时缴纳月租。', 7);
INSERT INTO `schedule` VALUES (10, '2025-09-06', '天干物燥，注意防火', 20);
INSERT INTO `schedule` VALUES (12, '2025-11-16', '接供水公司消息，停水半小时', 1);
INSERT INTO `schedule` VALUES (13, '2025-11-17', '电梯停运一天', 1);

-- ----------------------------
-- Table structure for solve
-- ----------------------------
DROP TABLE IF EXISTS `solve`;
CREATE TABLE `solve`  (
  `id` int(0) NOT NULL AUTO_INCREMENT,
  `address` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `date` date NULL DEFAULT NULL,
  `detail` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `userlist_id` int(0) NULL DEFAULT NULL,
  `status` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `houseid` int(0) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of solve
-- ----------------------------
INSERT INTO `solve` VALUES (11, '东莞市寮步镇锦绣花园56号4楼', '2024-06-16', '房门门栓损坏。', '张三', 31, '已处理', 17);
INSERT INTO `solve` VALUES (12, '深圳市盐田区大梅沙66号3楼', '2025-02-06', '空调坏了，打不开', '苏二', 29, '未处理', 21);
INSERT INTO `solve` VALUES (13, '深圳市盐田区大梅沙66号3楼', '2025-11-16', '灯管坏了', '苏二', 29, '未处理', 21);

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user`  (
  `id` int(0) NOT NULL AUTO_INCREMENT,
  `username` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `type` int(0) NULL DEFAULT NULL COMMENT '1为管理员，2为普通用户',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 24 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES (1, 'admin', '12345678', 1);
INSERT INTO `user` VALUES (19, '13192664967', '123456', 2);
INSERT INTO `user` VALUES (21, '13192665859', '123456', 2);
INSERT INTO `user` VALUES (22, '13356998564', '123456', 2);
INSERT INTO `user` VALUES (23, '16538276382', '123456', 2);
INSERT INTO `user` VALUES (24, '17745698745', '123456', 2);

-- ----------------------------
-- Table structure for userlist
-- ----------------------------
DROP TABLE IF EXISTS `userlist`;
CREATE TABLE `userlist`  (
  `id` int(0) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `idcard` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `phone` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `userid` int(0) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 34 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of userlist
-- ----------------------------
INSERT INTO `userlist` VALUES (27, '黄一', '440582199712267459', '13199772826', 1);
INSERT INTO `userlist` VALUES (29, '苏二', '445215966585236983', '13192664967', 19);
INSERT INTO `userlist` VALUES (31, '张三', '440582199512137569', '13192665859', 21);
INSERT INTO `userlist` VALUES (32, '李四', '440569199514285698', '13356998564', 22);
INSERT INTO `userlist` VALUES (33, '王五', '411466789654627835', '16538276382', 23);
INSERT INTO `userlist` VALUES (34, '赵六', '411198503021174', '17745698745', 24);

SET FOREIGN_KEY_CHECKS = 1;
