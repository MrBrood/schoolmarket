/*
 Navicat MySQL Data Transfer

 Source Server         : localhost
 Source Server Type    : MySQL
 Source Server Version : 80029
 Source Host           : localhost:3306
 Source Schema         : schoolmarket

 Target Server Type    : MySQL
 Target Server Version : 80029
 File Encoding         : 65001

 Date: 31/03/2024 14:51:55
*/


SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for xyz_content
-- ----------------------------
DROP TABLE IF EXISTS `xyz_content`;
CREATE TABLE `xyz_content`  (
                                `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键 广告位具体内容',
                                `category_id` bigint NOT NULL COMMENT '内容类目ID',
                                `title` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '内容标题',
                                `sub_title` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '子标题',
                                `title_desc` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '标题描述',
                                `url` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '链接,点击跳转的连接',
                                `pic` varchar(300) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '图片绝对路径',
                                `pic2` varchar(300) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '图片，可以做图片备份或者手机端显示的图片',
                                `content` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '内容',
                                `created` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '添加时间',
                                `updated` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '更新时间',
                                `sort` int NULL DEFAULT 0 COMMENT '0为默认 随便排序  随后按照数字的大小排序',
                                PRIMARY KEY (`id`) USING BTREE,
                                INDEX `category_id`(`category_id`) USING BTREE,
                                INDEX `updated`(`updated`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 51 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '主页中所显示的广告内容' ROW_FORMAT = DYNAMIC;




-- ----------------------------
-- Table structure for xyz_content_cat
-- ----------------------------
DROP TABLE IF EXISTS `xyz_content_cat`;
CREATE TABLE `xyz_content_cat`  (
                                    `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键 类目ID',
                                    `parent_id` bigint NOT NULL DEFAULT 0 COMMENT '父类目ID=0时，代表的是一级的类目',
                                    `name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '广告位的名称 比如首页打广告位轮播图',
                                    `state` int NULL DEFAULT 1 COMMENT '状态。可选值:1(正常),2(删除)',
                                    `sort_order` int NULL DEFAULT 0 COMMENT '排列序号，表示同级类目的展现次序，如数值相等则按名称次序排列。取值范围:大于零的整数',
                                    `is_parent` int NULL DEFAULT 0 COMMENT '该类目是否为父类目，1为true，0为false',
                                    `created` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                    `updated` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '更新时间',
                                    PRIMARY KEY (`id`) USING BTREE,
                                    INDEX `parent_id`(`parent_id`, `state`) USING BTREE,
                                    INDEX `sort_order`(`sort_order`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 30 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '内容分类 主页所显示内容的管理' ROW_FORMAT = DYNAMIC;



-- ----------------------------
-- Table structure for xyz_exchange
-- ----------------------------
DROP TABLE IF EXISTS `xyz_exchange`;
CREATE TABLE `xyz_exchange`  (
                                 `id` bigint NOT NULL AUTO_INCREMENT,
                                 `item_Id` bigint NOT NULL,
                                 `user_Id` bigint NOT NULL,
                                 `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
                                 `contact_way` int NOT NULL COMMENT '1手机 2QQ 3微信',
                                 `contact_info` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
                                 `create` datetime NULL DEFAULT CURRENT_TIMESTAMP,
                                 PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 19 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;



-- ----------------------------
-- Table structure for xyz_favorite
-- ----------------------------
DROP TABLE IF EXISTS `xyz_favorite`;
CREATE TABLE `xyz_favorite`  (
                                 `id` bigint NOT NULL AUTO_INCREMENT,
                                 `user_id` bigint NOT NULL,
                                 `item_id` bigint NOT NULL,
                                 `favorite` bigint NOT NULL DEFAULT 0 COMMENT '0喜欢 1不喜欢',
                                 `created` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
                                 PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 24 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;



-- ----------------------------
-- Table structure for xyz_item
-- ----------------------------
DROP TABLE IF EXISTS `xyz_item`;
CREATE TABLE `xyz_item`  (
                             `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键 不自增 设置',
                             `title` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '标题，题目',
                             `oldprice` bigint NULL DEFAULT NULL COMMENT '原价',
                             `price` bigint NOT NULL COMMENT '商品价格，单位为：分',
                             `sell_point` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商品买点',
                             `photo` varchar(250) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '封面',
                             `num` int NOT NULL DEFAULT 1 COMMENT '商品数量，默认为1',
                             `image` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '图片地址用，分割',
                             `cid` bigint NOT NULL DEFAULT 1 COMMENT '所属类目，叶子类目',
                             `state` int NOT NULL DEFAULT 1 COMMENT '商品状态，1-正常，2-下架，3-删除',
                             `created` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '添加时间',
                             `updated` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '更新时间',
                             `is_bargain` int NULL DEFAULT 0 COMMENT '是否可以讲价 0不可以  1可以',
                             `assay` int NULL DEFAULT 0 COMMENT '商品成色，物品成色分为1~10个等级代表二手物品的新旧程度。其中1~3代表商品已经无法正常使用，4~6代表商品部分功能无法使用，7~9代表商品功能正常，10代表该商品为全新',
                             `location` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '所在地信息 安阳工学院十里铺公寓',
                             `contact_way` int NULL DEFAULT NULL COMMENT '联系方式 1 手机 2QQ 3 微信',
                             `contact_info` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '联系方式 默认为改用户的联系方式',
                             `dealway` int NULL DEFAULT 0 COMMENT '交易方式 0私自联系交易',
                             `uid` bigint NULL DEFAULT 1 COMMENT '发布用户的id 1默认位官方用户',
                             `nick` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '昵称',
                             PRIMARY KEY (`id`) USING BTREE,
                             INDEX `cid`(`cid`) USING BTREE,
                             INDEX `status`(`state`) USING BTREE,
                             INDEX `updated`(`updated`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 154478247835699 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '暂定二手市场的商品表' ROW_FORMAT = DYNAMIC;



-- ----------------------------
-- Table structure for xyz_item_cat
-- ----------------------------
DROP TABLE IF EXISTS `xyz_item_cat`;
CREATE TABLE `xyz_item_cat`  (
                                 `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键，类目ID',
                                 `parent_id` bigint NOT NULL DEFAULT 0 COMMENT '父类目ID=0时，代表的是一级的类目，默认0',
                                 `name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '类目名称',
                                 `state` int NULL DEFAULT 1 COMMENT '状态。可选值:1(正常),0(删除)',
                                 `sort_order` int NULL DEFAULT 0 COMMENT '排列序号，表示同级类目的展现次序，如数值相等则按名称次序排列。取值范围:大于零的整数，默认为0',
                                 `is_parent` int NULL DEFAULT 0 COMMENT '该类目是否为父类目，1为true，0为false',
                                 `created` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                 `updated` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '更新时间',
                                 PRIMARY KEY (`id`) USING BTREE,
                                 INDEX `parent_id`(`parent_id`, `state`) USING BTREE,
                                 INDEX `sort_order`(`sort_order`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 36 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '二手市场的商品分类表' ROW_FORMAT = DYNAMIC;



-- ----------------------------
-- Table structure for xyz_manager_content
-- ----------------------------
DROP TABLE IF EXISTS `xyz_manager_content`;
CREATE TABLE `xyz_manager_content`  (
                                        `id` int NOT NULL AUTO_INCREMENT,
                                        `uid` int NOT NULL COMMENT '用户',
                                        `title` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '标题',
                                        `content` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '文章内容',
                                        `is_top` int NULL DEFAULT 0 COMMENT '默认0为不置顶 置顶的根据数值大小排序 同一数字的根据时间后的在上面',
                                        `created` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                        `updated` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '更新时间',
                                        PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '后台文章内容' ROW_FORMAT = DYNAMIC;



-- ----------------------------
-- Table structure for xyz_manager_message
-- ----------------------------
DROP TABLE IF EXISTS `xyz_manager_message`;
CREATE TABLE `xyz_manager_message`  (
                                        `id` int NOT NULL AUTO_INCREMENT COMMENT '主键',
                                        `uid` int NOT NULL COMMENT '用户id',
                                        `nick` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '一位神秘人' COMMENT '昵称',
                                        `message` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '空' COMMENT '留言内容 200以内  应该更少才对',
                                        `created` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                        PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '后台管理的留言板' ROW_FORMAT = DYNAMIC;



-- ----------------------------
-- Table structure for xyz_manager_tag
-- ----------------------------
DROP TABLE IF EXISTS `xyz_manager_tag`;
CREATE TABLE `xyz_manager_tag`  (
                                    `id` int NOT NULL AUTO_INCREMENT,
                                    `content` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '空' COMMENT '标签内容',
                                    `created` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                    PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;



-- ----------------------------
-- Table structure for xyz_manager_total
-- ----------------------------
DROP TABLE IF EXISTS `xyz_manager_total`;
CREATE TABLE `xyz_manager_total`  (
                                      `recordDateId` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '用 xxxx-xx-xx 日期作为主键 来统计访客等各种信息',
                                      `user_login` int NULL DEFAULT 0 COMMENT '会员登录的次数 当日统计',
                                      `user_register` int NULL DEFAULT 0 COMMENT '用户注册数量 当日统计',
                                      `user_visit` int NULL DEFAULT 0 COMMENT '用户浏览统计',
                                      `manager_push_content` int NULL DEFAULT 0 COMMENT '后台发帖统计',
                                      `created` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                      PRIMARY KEY (`recordDateId`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '用于统计站内信息' ROW_FORMAT = DYNAMIC;



-- ----------------------------
-- Table structure for xyz_message
-- ----------------------------
DROP TABLE IF EXISTS `xyz_message`;
CREATE TABLE `xyz_message`  (
                                `id` bigint NOT NULL AUTO_INCREMENT,
                                `user_id` bigint NOT NULL,
                                `item_id` bigint NOT NULL,
                                `msg` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
                                `created` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
                                `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
                                PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;



-- ----------------------------
-- Table structure for xyz_need
-- ----------------------------
DROP TABLE IF EXISTS `xyz_need`;
CREATE TABLE `xyz_need`  (
                             `id` bigint NOT NULL AUTO_INCREMENT,
                             `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '标题',
                             `xyz_desc` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '需求介绍 描述',
                             `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
                             `nick` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
                             `price` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
                             `xyz_type` int NOT NULL COMMENT '1担任需求 2学生兼职  3众包需求',
                             `jz_type` int NULL DEFAULT NULL COMMENT '1 临时工 2短期临时工作 3 寒假作业',
                             `jz_num` int NULL DEFAULT NULL COMMENT '兼职人数',
                             `jz_zhusu` int NULL DEFAULT 0 COMMENT '0 不提供  1提供餐饮 2提供住宿 3提供食宿',
                             `jz_price_type` int NULL DEFAULT NULL COMMENT '0 按日结算 1周 2月 3工作时长 4工作完成后',
                             `status` int NOT NULL DEFAULT 0 COMMENT '0 刚发布 未完成 1取消发布 2完成  ',
                             `user_id` bigint NULL DEFAULT NULL COMMENT '用户id',
                             PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 15 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;



-- ----------------------------
-- Table structure for xyz_need_fav
-- ----------------------------
DROP TABLE IF EXISTS `xyz_need_fav`;
CREATE TABLE `xyz_need_fav`  (
                                 `id` bigint NOT NULL AUTO_INCREMENT,
                                 `user_id` bigint NOT NULL,
                                 `need_id` bigint NOT NULL,
                                 `need_type` int NOT NULL DEFAULT 0 COMMENT '0 收藏 1 接受需求',
                                 PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;



-- ----------------------------
-- Table structure for xyz_user
-- ----------------------------
DROP TABLE IF EXISTS `xyz_user`;
CREATE TABLE `xyz_user`  (
                             `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
                             `username` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '用户名',
                             `password` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '密码，加密存储',
                             `phone` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '注册手机号',
                             `email` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '邮箱地址',
                             `created` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                             `updated` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '更新时间',
                             `birthday` datetime NULL DEFAULT NULL COMMENT '生日',
                             `nickname` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '姓名，昵称（例如QQ名称）',
                             `icon` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '头像图片地址',
                             `sex` int NULL DEFAULT 3 COMMENT '性别, 1:男，2:女，3：保密',
                             `re_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '真实名称',
                             `re_school` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '所属校园',
                             `re_idcard` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '身份证',
                             `state` int NULL DEFAULT 0 COMMENT '用户状态，0:正常，1:冻结',
                             `last_login_date` datetime NULL DEFAULT NULL COMMENT '最后登录时间',
                             `last_login_ip` datetime NULL DEFAULT NULL COMMENT '最后登录ip',
                             `is_del` int NULL DEFAULT 0 COMMENT '是否删除0正常1删除',
                             `is_email_confirmed` int NULL DEFAULT 0 COMMENT '是否绑定邮箱1绑定0未绑定',
                             `is_phone_confirmed` int NULL DEFAULT 0 COMMENT '是否绑定手机1绑定0未绑定',
                             `mac` char(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT 'mac地址',
                             `source` int NULL DEFAULT 0 COMMENT '1:WEB,2:IOS,3:ANDROID,4:WIFI,5:管理系统, 0:未知',
                             PRIMARY KEY (`id`) USING BTREE,
                             UNIQUE INDEX `username`(`username`) USING BTREE,
                             UNIQUE INDEX `phone`(`phone`) USING BTREE,
                             UNIQUE INDEX `email`(`email`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 23 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '用户信息表' ROW_FORMAT = DYNAMIC;



-- ----------------------------
-- Table structure for xyz_manager_user
-- ----------------------------
DROP TABLE IF EXISTS `xyz_manager_user`;
CREATE TABLE `xyz_manager_user`  (
                                     `id` int NOT NULL AUTO_INCREMENT,
                                     `name` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '用户的真是名称',
                                     `nick` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '一位小可爱' COMMENT '昵称',
                                     `phone` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '电话',
                                     `email` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '邮箱',
                                     `created` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                     `updated` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '更新时间',
                                     `password` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '密码',
                                     PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '后台管理的用户' ROW_FORMAT = DYNAMIC;
