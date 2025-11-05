-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
--
-- Host: localhost    Database: cl98721117
-- ------------------------------------------------------
-- Server version	5.7.31

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `cl98721117`
--

/*!40000 DROP DATABASE IF EXISTS `cl98721117`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `cl98721117` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `cl98721117`;

--
-- Table structure for table `changdixinxi`
--

DROP TABLE IF EXISTS `changdixinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `changdixinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `changdimingcheng` varchar(200) NOT NULL COMMENT '场地名称',
  `changditupian` longtext COMMENT '场地图片',
  `changdimianji` varchar(200) DEFAULT NULL COMMENT '场地面积',
  `keyueshijian` varchar(200) DEFAULT NULL COMMENT '可约时间',
  `changdixiangqing` longtext COMMENT '场地详情',
  `keyuezhuangtai` varchar(200) DEFAULT NULL COMMENT '可约状态',
  `changdisheshi` longtext COMMENT '场地设施',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=67 DEFAULT CHARSET=utf8 COMMENT='场地信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `changdixinxi`
--

LOCK TABLES `changdixinxi` WRITE;
/*!40000 ALTER TABLE `changdixinxi` DISABLE KEYS */;
INSERT INTO `changdixinxi` VALUES (61,'2024-03-03 14:37:42','场地名称1','file/changdixinxiChangditupian1.jpg,file/changdixinxiChangditupian2.jpg,file/changdixinxiChangditupian3.jpg','场地面积1','可约时间1','场地详情1','已预约','场地设施1'),(62,'2024-03-03 14:37:42','场地名称2','file/changdixinxiChangditupian2.jpg,file/changdixinxiChangditupian3.jpg,file/changdixinxiChangditupian4.jpg','场地面积2','可约时间2','场地详情2','已预约','场地设施2'),(63,'2024-03-03 14:37:42','场地名称3','file/changdixinxiChangditupian3.jpg,file/changdixinxiChangditupian4.jpg,file/changdixinxiChangditupian5.jpg','场地面积3','可约时间3','场地详情3','已预约','场地设施3'),(64,'2024-03-03 14:37:42','场地名称4','file/changdixinxiChangditupian4.jpg,file/changdixinxiChangditupian5.jpg,file/changdixinxiChangditupian6.jpg','场地面积4','可约时间4','场地详情4','已预约','场地设施4'),(65,'2024-03-03 14:37:42','场地名称5','file/changdixinxiChangditupian5.jpg,file/changdixinxiChangditupian6.jpg,file/changdixinxiChangditupian7.jpg','场地面积5','可约时间5','场地详情5','已预约','场地设施5'),(66,'2024-03-03 14:37:42','场地名称6','file/changdixinxiChangditupian6.jpg,file/changdixinxiChangditupian7.jpg,file/changdixinxiChangditupian8.jpg','场地面积6','可约时间6','场地详情6','已预约','场地设施6');
/*!40000 ALTER TABLE `changdixinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) DEFAULT NULL COMMENT '配置参数值',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='配置文件';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,'swiper1','file/swiperPicture1.jpg'),(2,'swiper2','file/swiperPicture2.jpg'),(3,'swiper3','file/swiperPicture3.jpg');
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `huiyuan`
--

DROP TABLE IF EXISTS `huiyuan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `huiyuan` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `huiyuanzhanghao` varchar(200) NOT NULL COMMENT '会员账号',
  `mima` varchar(200) NOT NULL COMMENT '密码',
  `huiyuanxingming` varchar(200) NOT NULL COMMENT '会员姓名',
  `touxiang` longtext COMMENT '头像',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `shoujihaoma` varchar(200) DEFAULT NULL COMMENT '手机号码',
  `jiaolianzhanghao` varchar(200) DEFAULT NULL COMMENT '教练账号',
  PRIMARY KEY (`id`),
  UNIQUE KEY `huiyuanzhanghao` (`huiyuanzhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8 COMMENT='会员';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `huiyuan`
--

LOCK TABLES `huiyuan` WRITE;
/*!40000 ALTER TABLE `huiyuan` DISABLE KEYS */;
INSERT INTO `huiyuan` VALUES (41,'2024-03-03 14:37:42','会员账号1','123456','会员姓名1','file/huiyuanTouxiang1.jpg','男','19819881111','教练账号1'),(42,'2024-03-03 14:37:42','会员账号2','123456','会员姓名2','file/huiyuanTouxiang2.jpg','男','19819881112','教练账号2'),(43,'2024-03-03 14:37:42','会员账号3','123456','会员姓名3','file/huiyuanTouxiang3.jpg','男','19819881113','教练账号3'),(44,'2024-03-03 14:37:42','会员账号4','123456','会员姓名4','file/huiyuanTouxiang4.jpg','男','19819881114','教练账号4'),(45,'2024-03-03 14:37:42','会员账号5','123456','会员姓名5','file/huiyuanTouxiang5.jpg','男','19819881115','教练账号5'),(46,'2024-03-03 14:37:42','会员账号6','123456','会员姓名6','file/huiyuanTouxiang6.jpg','男','19819881116','教练账号6');
/*!40000 ALTER TABLE `huiyuan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `huiyuanyuyue`
--

DROP TABLE IF EXISTS `huiyuanyuyue`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `huiyuanyuyue` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `changdimingcheng` varchar(200) DEFAULT NULL COMMENT '场地名称',
  `changdimianji` varchar(200) DEFAULT NULL COMMENT '场地面积',
  `keyueshijian` varchar(200) DEFAULT NULL COMMENT '可约时间',
  `huiyuanzhanghao` varchar(200) DEFAULT NULL COMMENT '会员账号',
  `huiyuanxingming` varchar(200) DEFAULT NULL COMMENT '会员姓名',
  `yuyueshijian` datetime DEFAULT NULL COMMENT '预约时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=87 DEFAULT CHARSET=utf8 COMMENT='会员预约';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `huiyuanyuyue`
--

LOCK TABLES `huiyuanyuyue` WRITE;
/*!40000 ALTER TABLE `huiyuanyuyue` DISABLE KEYS */;
INSERT INTO `huiyuanyuyue` VALUES (81,'2024-03-03 14:37:42','场地名称1','场地面积1','可约时间1','会员账号1','会员姓名1','2024-03-03 22:37:42'),(82,'2024-03-03 14:37:42','场地名称2','场地面积2','可约时间2','会员账号2','会员姓名2','2024-03-03 22:37:42'),(83,'2024-03-03 14:37:42','场地名称3','场地面积3','可约时间3','会员账号3','会员姓名3','2024-03-03 22:37:42'),(84,'2024-03-03 14:37:42','场地名称4','场地面积4','可约时间4','会员账号4','会员姓名4','2024-03-03 22:37:42'),(85,'2024-03-03 14:37:42','场地名称5','场地面积5','可约时间5','会员账号5','会员姓名5','2024-03-03 22:37:42'),(86,'2024-03-03 14:37:42','场地名称6','场地面积6','可约时间6','会员账号6','会员姓名6','2024-03-03 22:37:42');
/*!40000 ALTER TABLE `huiyuanyuyue` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jiaolian`
--

DROP TABLE IF EXISTS `jiaolian`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jiaolian` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `jiaolianzhanghao` varchar(200) NOT NULL COMMENT '教练账号',
  `jiaolianmima` varchar(200) NOT NULL COMMENT '教练密码',
  `jiaolianxingming` varchar(200) NOT NULL COMMENT '教练姓名',
  `zhaopian` longtext COMMENT '照片',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `lianxidianhua` varchar(200) DEFAULT NULL COMMENT '联系电话',
  PRIMARY KEY (`id`),
  UNIQUE KEY `jiaolianzhanghao` (`jiaolianzhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8 COMMENT='教练';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jiaolian`
--

LOCK TABLES `jiaolian` WRITE;
/*!40000 ALTER TABLE `jiaolian` DISABLE KEYS */;
INSERT INTO `jiaolian` VALUES (51,'2024-03-03 14:37:42','教练账号1','123456','教练姓名1','file/jiaolianZhaopian1.jpg','男','联系电话1'),(52,'2024-03-03 14:37:42','教练账号2','123456','教练姓名2','file/jiaolianZhaopian2.jpg','男','联系电话2'),(53,'2024-03-03 14:37:42','教练账号3','123456','教练姓名3','file/jiaolianZhaopian3.jpg','男','联系电话3'),(54,'2024-03-03 14:37:42','教练账号4','123456','教练姓名4','file/jiaolianZhaopian4.jpg','男','联系电话4'),(55,'2024-03-03 14:37:42','教练账号5','123456','教练姓名5','file/jiaolianZhaopian5.jpg','男','联系电话5'),(56,'2024-03-03 14:37:42','教练账号6','123456','教练姓名6','file/jiaolianZhaopian6.jpg','男','联系电话6');
/*!40000 ALTER TABLE `jiaolian` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jiaolianyuyue`
--

DROP TABLE IF EXISTS `jiaolianyuyue`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jiaolianyuyue` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `changdimingcheng` varchar(200) DEFAULT NULL COMMENT '场地名称',
  `changdimianji` varchar(200) DEFAULT NULL COMMENT '场地面积',
  `keyueshijian` varchar(200) DEFAULT NULL COMMENT '可约时间',
  `jiaolianzhanghao` varchar(200) DEFAULT NULL COMMENT '教练账号',
  `jiaolianxingming` varchar(200) DEFAULT NULL COMMENT '教练姓名',
  `yuyueshijian` datetime DEFAULT NULL COMMENT '预约时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=97 DEFAULT CHARSET=utf8 COMMENT='教练预约';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jiaolianyuyue`
--

LOCK TABLES `jiaolianyuyue` WRITE;
/*!40000 ALTER TABLE `jiaolianyuyue` DISABLE KEYS */;
INSERT INTO `jiaolianyuyue` VALUES (91,'2024-03-03 14:37:42','场地名称1','场地面积1','可约时间1','教练账号1','教练姓名1','2024-03-03 22:37:42'),(92,'2024-03-03 14:37:42','场地名称2','场地面积2','可约时间2','教练账号2','教练姓名2','2024-03-03 22:37:42'),(93,'2024-03-03 14:37:42','场地名称3','场地面积3','可约时间3','教练账号3','教练姓名3','2024-03-03 22:37:42'),(94,'2024-03-03 14:37:42','场地名称4','场地面积4','可约时间4','教练账号4','教练姓名4','2024-03-03 22:37:42'),(95,'2024-03-03 14:37:42','场地名称5','场地面积5','可约时间5','教练账号5','教练姓名5','2024-03-03 22:37:42'),(96,'2024-03-03 14:37:42','场地名称6','场地面积6','可约时间6','教练账号6','教练姓名6','2024-03-03 22:37:42');
/*!40000 ALTER TABLE `jiaolianyuyue` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kechenggoumai`
--

DROP TABLE IF EXISTS `kechenggoumai`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `kechenggoumai` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `kechengmingcheng` varchar(200) DEFAULT NULL COMMENT '课程名称',
  `kechengjiage` varchar(200) DEFAULT NULL COMMENT '课程价格',
  `kechengjianjie` longtext COMMENT '课程简介',
  `jiaolianzhanghao` varchar(200) DEFAULT NULL COMMENT '教练账号',
  `jiaolianxingming` varchar(200) DEFAULT NULL COMMENT '教练姓名',
  `goumaishijian` datetime DEFAULT NULL COMMENT '购买时间',
  `yonghuzhanghao` varchar(200) DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(200) DEFAULT NULL COMMENT '用户姓名',
  `ispay` varchar(200) DEFAULT NULL COMMENT '是否支付',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=127 DEFAULT CHARSET=utf8 COMMENT='课程购买';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kechenggoumai`
--

LOCK TABLES `kechenggoumai` WRITE;
/*!40000 ALTER TABLE `kechenggoumai` DISABLE KEYS */;
INSERT INTO `kechenggoumai` VALUES (121,'2024-03-03 14:37:42','课程名称1','课程价格1','课程简介1','教练账号1','教练姓名1','2024-03-03 22:37:42','用户账号1','用户姓名1','未支付'),(122,'2024-03-03 14:37:42','课程名称2','课程价格2','课程简介2','教练账号2','教练姓名2','2024-03-03 22:37:42','用户账号2','用户姓名2','未支付'),(123,'2024-03-03 14:37:42','课程名称3','课程价格3','课程简介3','教练账号3','教练姓名3','2024-03-03 22:37:42','用户账号3','用户姓名3','未支付'),(124,'2024-03-03 14:37:42','课程名称4','课程价格4','课程简介4','教练账号4','教练姓名4','2024-03-03 22:37:42','用户账号4','用户姓名4','未支付'),(125,'2024-03-03 14:37:42','课程名称5','课程价格5','课程简介5','教练账号5','教练姓名5','2024-03-03 22:37:42','用户账号5','用户姓名5','未支付'),(126,'2024-03-03 14:37:42','课程名称6','课程价格6','课程简介6','教练账号6','教练姓名6','2024-03-03 22:37:42','用户账号6','用户姓名6','未支付');
/*!40000 ALTER TABLE `kechenggoumai` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kechengyuyue`
--

DROP TABLE IF EXISTS `kechengyuyue`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `kechengyuyue` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `kechengmingcheng` varchar(200) DEFAULT NULL COMMENT '课程名称',
  `jiaolianzhanghao` varchar(200) DEFAULT NULL COMMENT '教练账号',
  `jiaolianxingming` varchar(200) DEFAULT NULL COMMENT '教练姓名',
  `yuyueshijian` datetime DEFAULT NULL COMMENT '预约时间',
  `huiyuanzhanghao` varchar(200) DEFAULT NULL COMMENT '会员账号',
  `huiyuanxingming` varchar(200) DEFAULT NULL COMMENT '会员姓名',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=137 DEFAULT CHARSET=utf8 COMMENT='课程预约';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kechengyuyue`
--

LOCK TABLES `kechengyuyue` WRITE;
/*!40000 ALTER TABLE `kechengyuyue` DISABLE KEYS */;
INSERT INTO `kechengyuyue` VALUES (131,'2024-03-03 14:37:42','课程名称1','教练账号1','教练姓名1','2024-03-03 22:37:42','会员账号1','会员姓名1'),(132,'2024-03-03 14:37:42','课程名称2','教练账号2','教练姓名2','2024-03-03 22:37:42','会员账号2','会员姓名2'),(133,'2024-03-03 14:37:42','课程名称3','教练账号3','教练姓名3','2024-03-03 22:37:42','会员账号3','会员姓名3'),(134,'2024-03-03 14:37:42','课程名称4','教练账号4','教练姓名4','2024-03-03 22:37:42','会员账号4','会员姓名4'),(135,'2024-03-03 14:37:42','课程名称5','教练账号5','教练姓名5','2024-03-03 22:37:42','会员账号5','会员姓名5'),(136,'2024-03-03 14:37:42','课程名称6','教练账号6','教练姓名6','2024-03-03 22:37:42','会员账号6','会员姓名6');
/*!40000 ALTER TABLE `kechengyuyue` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lanqiukecheng`
--

DROP TABLE IF EXISTS `lanqiukecheng`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `lanqiukecheng` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `kechengmingcheng` varchar(200) DEFAULT NULL COMMENT '课程名称',
  `kechengjiage` int(11) DEFAULT NULL COMMENT '课程价格',
  `kechengjianjie` longtext COMMENT '课程简介',
  `kechengxiangqing` longtext COMMENT '课程详情',
  `jiaolianzhanghao` varchar(200) DEFAULT NULL COMMENT '教练账号',
  `jiaolianxingming` varchar(200) DEFAULT NULL COMMENT '教练姓名',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=117 DEFAULT CHARSET=utf8 COMMENT='篮球课程';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lanqiukecheng`
--

LOCK TABLES `lanqiukecheng` WRITE;
/*!40000 ALTER TABLE `lanqiukecheng` DISABLE KEYS */;
INSERT INTO `lanqiukecheng` VALUES (111,'2024-03-03 14:37:42','课程名称1',1,'课程简介1','课程详情1','教练账号1','教练姓名1'),(112,'2024-03-03 14:37:42','课程名称2',2,'课程简介2','课程详情2','教练账号2','教练姓名2'),(113,'2024-03-03 14:37:42','课程名称3',3,'课程简介3','课程详情3','教练账号3','教练姓名3'),(114,'2024-03-03 14:37:42','课程名称4',4,'课程简介4','课程详情4','教练账号4','教练姓名4'),(115,'2024-03-03 14:37:42','课程名称5',5,'课程简介5','课程详情5','教练账号5','教练姓名5'),(116,'2024-03-03 14:37:42','课程名称6',6,'课程简介6','课程详情6','教练账号6','教练姓名6');
/*!40000 ALTER TABLE `lanqiukecheng` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu`
--

DROP TABLE IF EXISTS `menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `menu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `menujson` longtext COMMENT '菜单',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='菜单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu`
--

LOCK TABLES `menu` WRITE;
/*!40000 ALTER TABLE `menu` DISABLE KEYS */;
INSERT INTO `menu` VALUES (1,'2024-03-03 14:37:42','[{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-shop\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"会员\",\"menuJump\":\"列表\",\"tableName\":\"huiyuan\"}],\"fontClass\":\"icon-user5\",\"menu\":\"会员管理\",\"unicode\":\"&#xef9b;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-newshot\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"menu\":\"培训计划\",\"menuJump\":\"列表\",\"tableName\":\"peixunjihua\"}],\"fontClass\":\"icon-common49\",\"menu\":\"培训计划管理\",\"unicode\":\"&#xef79;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-copy\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"用户\",\"menuJump\":\"列表\",\"tableName\":\"yonghu\"}],\"fontClass\":\"icon-user6\",\"menu\":\"用户管理\",\"unicode\":\"&#xef9c;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-link\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"场地信息\",\"menuJump\":\"列表\",\"tableName\":\"changdixinxi\"},{\"appFrontIcon\":\"cuIcon-cardboard\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"会员预约\",\"menuJump\":\"列表\",\"tableName\":\"huiyuanyuyue\"},{\"appFrontIcon\":\"cuIcon-time\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"用户预约\",\"menuJump\":\"列表\",\"tableName\":\"yonghuyuyue\"},{\"appFrontIcon\":\"cuIcon-time\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"教练预约\",\"menuJump\":\"列表\",\"tableName\":\"jiaolianyuyue\"}],\"fontClass\":\"icon-common38\",\"menu\":\"场地信息管理\",\"unicode\":\"&#xeeb2;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-copy\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"教练\",\"menuJump\":\"列表\",\"tableName\":\"jiaolian\"},{\"appFrontIcon\":\"cuIcon-newshot\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"menu\":\"预约教练\",\"menuJump\":\"列表\",\"tableName\":\"yuyuejiaolian\"}],\"fontClass\":\"icon-user7\",\"menu\":\"教练管理\",\"unicode\":\"&#xef9d;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-present\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"menu\":\"篮球课程\",\"menuJump\":\"列表\",\"tableName\":\"lanqiukecheng\"},{\"appFrontIcon\":\"cuIcon-qrcode\",\"buttons\":[\"查看\",\"修改\"],\"menu\":\"课程购买\",\"menuJump\":\"列表\",\"tableName\":\"kechenggoumai\"}],\"fontClass\":\"icon-common41\",\"menu\":\"篮球课程管理\",\"unicode\":\"&#xeede;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-similar\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"menu\":\"训练课程\",\"menuJump\":\"列表\",\"tableName\":\"xunliankecheng\"},{\"appFrontIcon\":\"cuIcon-vip\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"menu\":\"课程预约\",\"menuJump\":\"列表\",\"tableName\":\"kechengyuyue\"}],\"fontClass\":\"icon-common16\",\"menu\":\"训练课程管理\",\"unicode\":\"&#xedfd;\"}],\"frontMenu\":[],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"管理员\",\"tableName\":\"users\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-present\",\"buttons\":[\"查看\",\"购买\"],\"menu\":\"篮球课程\",\"menuJump\":\"列表\",\"tableName\":\"lanqiukecheng\"},{\"appFrontIcon\":\"cuIcon-qrcode\",\"buttons\":[\"查看\",\"修改\",\"删除\",\"支付\"],\"menu\":\"课程购买\",\"menuJump\":\"列表\",\"tableName\":\"kechenggoumai\"}],\"fontClass\":\"icon-common41\",\"menu\":\"篮球课程管理\",\"unicode\":\"&#xeede;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-link\",\"buttons\":[\"查看\",\"预约\",\"用户预约\",\"删除\"],\"menu\":\"场地信息\",\"menuJump\":\"列表\",\"tableName\":\"changdixinxi\"},{\"appFrontIcon\":\"cuIcon-time\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"menu\":\"用户预约\",\"menuJump\":\"列表\",\"tableName\":\"yonghuyuyue\"}],\"fontClass\":\"icon-common38\",\"menu\":\"场地信息管理\",\"unicode\":\"&#xeeb2;\"}],\"frontMenu\":[],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"是\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"用户\",\"tableName\":\"yonghu\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-link\",\"buttons\":[\"查看\",\"预约\",\"会员预约\",\"删除\"],\"menu\":\"场地信息\",\"menuJump\":\"列表\",\"tableName\":\"changdixinxi\"},{\"appFrontIcon\":\"cuIcon-cardboard\",\"buttons\":[\"查看\",\"删除\",\"修改\"],\"menu\":\"会员预约\",\"menuJump\":\"列表\",\"tableName\":\"huiyuanyuyue\"}],\"fontClass\":\"icon-common38\",\"menu\":\"场地信息管理\",\"unicode\":\"&#xeeb2;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-similar\",\"buttons\":[\"查看\",\"预约\",\"删除\"],\"menu\":\"训练课程\",\"menuJump\":\"列表\",\"tableName\":\"xunliankecheng\"},{\"appFrontIcon\":\"cuIcon-vip\",\"buttons\":[\"查看\",\"删除\",\"修改\"],\"menu\":\"课程预约\",\"menuJump\":\"列表\",\"tableName\":\"kechengyuyue\"}],\"fontClass\":\"icon-common16\",\"menu\":\"训练课程管理\",\"unicode\":\"&#xedfd;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-copy\",\"buttons\":[\"查看\",\"预约\",\"删除\"],\"menu\":\"教练\",\"menuJump\":\"列表\",\"tableName\":\"jiaolian\"},{\"appFrontIcon\":\"cuIcon-newshot\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"预约教练\",\"menuJump\":\"列表\",\"tableName\":\"yuyuejiaolian\"}],\"fontClass\":\"icon-user7\",\"menu\":\"教练管理\",\"unicode\":\"&#xef9d;\"}],\"frontMenu\":[],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"是\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"会员\",\"tableName\":\"huiyuan\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-shop\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"会员\",\"menuJump\":\"列表\",\"tableName\":\"huiyuan\"}],\"fontClass\":\"icon-user5\",\"menu\":\"会员管理\",\"unicode\":\"&#xef9b;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-newshot\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"培训计划\",\"menuJump\":\"列表\",\"tableName\":\"peixunjihua\"}],\"fontClass\":\"icon-common49\",\"menu\":\"培训计划管理\",\"unicode\":\"&#xef79;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-present\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"篮球课程\",\"menuJump\":\"列表\",\"tableName\":\"lanqiukecheng\"},{\"appFrontIcon\":\"cuIcon-qrcode\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"课程购买\",\"menuJump\":\"列表\",\"tableName\":\"kechenggoumai\"}],\"fontClass\":\"icon-common41\",\"menu\":\"篮球课程管理\",\"unicode\":\"&#xeede;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-link\",\"buttons\":[\"查看\",\"预约\",\"删除\",\"教练预约\"],\"menu\":\"场地信息\",\"menuJump\":\"列表\",\"tableName\":\"changdixinxi\"},{\"appFrontIcon\":\"cuIcon-time\",\"buttons\":[\"查看\",\"删除\",\"修改\"],\"menu\":\"教练预约\",\"menuJump\":\"列表\",\"tableName\":\"jiaolianyuyue\"}],\"fontClass\":\"icon-common38\",\"menu\":\"场地信息管理\",\"unicode\":\"&#xeeb2;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-similar\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"训练课程\",\"menuJump\":\"列表\",\"tableName\":\"xunliankecheng\"},{\"appFrontIcon\":\"cuIcon-vip\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"课程预约\",\"menuJump\":\"列表\",\"tableName\":\"kechengyuyue\"}],\"fontClass\":\"icon-common16\",\"menu\":\"训练课程管理\",\"unicode\":\"&#xedfd;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-newshot\",\"buttons\":[\"查看\",\"删除\",\"审核\"],\"menu\":\"预约教练\",\"menuJump\":\"列表\",\"tableName\":\"yuyuejiaolian\"}],\"fontClass\":\"icon-user7\",\"menu\":\"教练管理\",\"unicode\":\"&#xef9d;\"}],\"frontMenu\":[],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"教练\",\"tableName\":\"jiaolian\"}]');
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `peixunjihua`
--

DROP TABLE IF EXISTS `peixunjihua`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `peixunjihua` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `jihuamingcheng` varchar(200) NOT NULL COMMENT '计划名称',
  `peixunshijian` varchar(200) NOT NULL COMMENT '培训时间',
  `jihuaneirong` longtext COMMENT '计划内容',
  `peixunneirong` longtext COMMENT '培训内容',
  `zhidingshijian` datetime DEFAULT NULL COMMENT '制定时间',
  `jiaolianzhanghao` varchar(200) DEFAULT NULL COMMENT '教练账号',
  `jiaolianxingming` varchar(200) DEFAULT NULL COMMENT '教练姓名',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=147 DEFAULT CHARSET=utf8 COMMENT='培训计划';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `peixunjihua`
--

LOCK TABLES `peixunjihua` WRITE;
/*!40000 ALTER TABLE `peixunjihua` DISABLE KEYS */;
INSERT INTO `peixunjihua` VALUES (141,'2024-03-03 14:37:42','计划名称1','培训时间1','计划内容1','培训内容1','2024-03-03 22:37:42','教练账号1','教练姓名1'),(142,'2024-03-03 14:37:42','计划名称2','培训时间2','计划内容2','培训内容2','2024-03-03 22:37:42','教练账号2','教练姓名2'),(143,'2024-03-03 14:37:42','计划名称3','培训时间3','计划内容3','培训内容3','2024-03-03 22:37:42','教练账号3','教练姓名3'),(144,'2024-03-03 14:37:42','计划名称4','培训时间4','计划内容4','培训内容4','2024-03-03 22:37:42','教练账号4','教练姓名4'),(145,'2024-03-03 14:37:42','计划名称5','培训时间5','计划内容5','培训内容5','2024-03-03 22:37:42','教练账号5','教练姓名5'),(146,'2024-03-03 14:37:42','计划名称6','培训时间6','计划内容6','培训内容6','2024-03-03 22:37:42','教练账号6','教练姓名6');
/*!40000 ALTER TABLE `peixunjihua` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `token`
--

DROP TABLE IF EXISTS `token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `token` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `tablename` varchar(100) DEFAULT NULL COMMENT '表名',
  `role` varchar(100) DEFAULT NULL COMMENT '角色',
  `token` varchar(200) NOT NULL COMMENT '密码',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  `expiratedtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '过期时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='token表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token`
--

LOCK TABLES `token` WRITE;
/*!40000 ALTER TABLE `token` DISABLE KEYS */;
/*!40000 ALTER TABLE `token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) NOT NULL COMMENT '用户名',
  `password` varchar(200) NOT NULL COMMENT '密码',
  `role` varchar(200) DEFAULT NULL COMMENT '角色',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='管理员';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'2024-03-03 14:37:42','admin','admin','管理员');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `xunliankecheng`
--

DROP TABLE IF EXISTS `xunliankecheng`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `xunliankecheng` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `kechengmingcheng` varchar(200) DEFAULT NULL COMMENT '课程名称',
  `kechengjianjie` varchar(200) DEFAULT NULL COMMENT '课程简介',
  `jiaolianzhanghao` varchar(200) DEFAULT NULL COMMENT '教练账号',
  `jiaolianxingming` varchar(200) DEFAULT NULL COMMENT '教练姓名',
  `huiyuanzhanghao` varchar(200) DEFAULT NULL COMMENT '会员账号',
  `huiyuanxingming` varchar(200) DEFAULT NULL COMMENT '会员姓名',
  `kechengxiangqing` longtext COMMENT '课程详情',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=157 DEFAULT CHARSET=utf8 COMMENT='训练课程';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `xunliankecheng`
--

LOCK TABLES `xunliankecheng` WRITE;
/*!40000 ALTER TABLE `xunliankecheng` DISABLE KEYS */;
INSERT INTO `xunliankecheng` VALUES (151,'2024-03-03 14:37:42','课程名称1','课程简介1','教练账号1','教练姓名1','会员账号1','会员姓名1','课程详情1'),(152,'2024-03-03 14:37:42','课程名称2','课程简介2','教练账号2','教练姓名2','会员账号2','会员姓名2','课程详情2'),(153,'2024-03-03 14:37:42','课程名称3','课程简介3','教练账号3','教练姓名3','会员账号3','会员姓名3','课程详情3'),(154,'2024-03-03 14:37:42','课程名称4','课程简介4','教练账号4','教练姓名4','会员账号4','会员姓名4','课程详情4'),(155,'2024-03-03 14:37:42','课程名称5','课程简介5','教练账号5','教练姓名5','会员账号5','会员姓名5','课程详情5'),(156,'2024-03-03 14:37:42','课程名称6','课程简介6','教练账号6','教练姓名6','会员账号6','会员姓名6','课程详情6');
/*!40000 ALTER TABLE `xunliankecheng` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yonghu`
--

DROP TABLE IF EXISTS `yonghu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yonghu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yonghuzhanghao` varchar(200) NOT NULL COMMENT '用户账号',
  `yonghumima` varchar(200) NOT NULL COMMENT '用户密码',
  `yonghuxingming` varchar(200) NOT NULL COMMENT '用户姓名',
  `touxiang` longtext COMMENT '头像',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `shoujihaoma` varchar(200) DEFAULT NULL COMMENT '手机号码',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yonghuzhanghao` (`yonghuzhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8 COMMENT='用户';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yonghu`
--

LOCK TABLES `yonghu` WRITE;
/*!40000 ALTER TABLE `yonghu` DISABLE KEYS */;
INSERT INTO `yonghu` VALUES (31,'2024-03-03 14:37:42','用户账号1','123456','用户姓名1','file/yonghuTouxiang1.jpg','男','19819881111'),(32,'2024-03-03 14:37:42','用户账号2','123456','用户姓名2','file/yonghuTouxiang2.jpg','男','19819881112'),(33,'2024-03-03 14:37:42','用户账号3','123456','用户姓名3','file/yonghuTouxiang3.jpg','男','19819881113'),(34,'2024-03-03 14:37:42','用户账号4','123456','用户姓名4','file/yonghuTouxiang4.jpg','男','19819881114'),(35,'2024-03-03 14:37:42','用户账号5','123456','用户姓名5','file/yonghuTouxiang5.jpg','男','19819881115'),(36,'2024-03-03 14:37:42','用户账号6','123456','用户姓名6','file/yonghuTouxiang6.jpg','男','19819881116');
/*!40000 ALTER TABLE `yonghu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yonghuyuyue`
--

DROP TABLE IF EXISTS `yonghuyuyue`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yonghuyuyue` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `changdimingcheng` varchar(200) DEFAULT NULL COMMENT '场地名称',
  `changdimianji` varchar(200) DEFAULT NULL COMMENT '场地面积',
  `keyueshijian` varchar(200) DEFAULT NULL COMMENT '可约时间',
  `yonghuzhanghao` varchar(200) DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(200) DEFAULT NULL COMMENT '用户姓名',
  `yuyueshijian` datetime DEFAULT NULL COMMENT '预约时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=77 DEFAULT CHARSET=utf8 COMMENT='用户预约';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yonghuyuyue`
--

LOCK TABLES `yonghuyuyue` WRITE;
/*!40000 ALTER TABLE `yonghuyuyue` DISABLE KEYS */;
INSERT INTO `yonghuyuyue` VALUES (71,'2024-03-03 14:37:42','场地名称1','场地面积1','可约时间1','用户账号1','用户姓名1','2024-03-03 22:37:42'),(72,'2024-03-03 14:37:42','场地名称2','场地面积2','可约时间2','用户账号2','用户姓名2','2024-03-03 22:37:42'),(73,'2024-03-03 14:37:42','场地名称3','场地面积3','可约时间3','用户账号3','用户姓名3','2024-03-03 22:37:42'),(74,'2024-03-03 14:37:42','场地名称4','场地面积4','可约时间4','用户账号4','用户姓名4','2024-03-03 22:37:42'),(75,'2024-03-03 14:37:42','场地名称5','场地面积5','可约时间5','用户账号5','用户姓名5','2024-03-03 22:37:42'),(76,'2024-03-03 14:37:42','场地名称6','场地面积6','可约时间6','用户账号6','用户姓名6','2024-03-03 22:37:42');
/*!40000 ALTER TABLE `yonghuyuyue` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yuyuejiaolian`
--

DROP TABLE IF EXISTS `yuyuejiaolian`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yuyuejiaolian` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `jiaolianzhanghao` varchar(200) DEFAULT NULL COMMENT '教练账号',
  `jiaolianxingming` varchar(200) DEFAULT NULL COMMENT '教练姓名',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `lianxidianhua` varchar(200) DEFAULT NULL COMMENT '联系电话',
  `huiyuanzhanghao` varchar(200) DEFAULT NULL COMMENT '会员账号',
  `huiyuanxingming` varchar(200) DEFAULT NULL COMMENT '会员姓名',
  `sfsh` varchar(200) DEFAULT NULL COMMENT '是否审核',
  `shhf` longtext COMMENT '回复内容',
  `yuyueshijian` datetime DEFAULT NULL COMMENT '预约时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=107 DEFAULT CHARSET=utf8 COMMENT='预约教练';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yuyuejiaolian`
--

LOCK TABLES `yuyuejiaolian` WRITE;
/*!40000 ALTER TABLE `yuyuejiaolian` DISABLE KEYS */;
INSERT INTO `yuyuejiaolian` VALUES (101,'2024-03-03 14:37:42','教练账号1','教练姓名1','性别1','19819881111','会员账号1','会员姓名1','是','','2024-03-03 22:37:42'),(102,'2024-03-03 14:37:42','教练账号2','教练姓名2','性别2','19819881112','会员账号2','会员姓名2','是','','2024-03-03 22:37:42'),(103,'2024-03-03 14:37:42','教练账号3','教练姓名3','性别3','19819881113','会员账号3','会员姓名3','是','','2024-03-03 22:37:42'),(104,'2024-03-03 14:37:42','教练账号4','教练姓名4','性别4','19819881114','会员账号4','会员姓名4','是','','2024-03-03 22:37:42'),(105,'2024-03-03 14:37:42','教练账号5','教练姓名5','性别5','19819881115','会员账号5','会员姓名5','是','','2024-03-03 22:37:42'),(106,'2024-03-03 14:37:42','教练账号6','教练姓名6','性别6','19819881116','会员账号6','会员姓名6','是','','2024-03-03 22:37:42');
/*!40000 ALTER TABLE `yuyuejiaolian` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-04-11 15:14:02
