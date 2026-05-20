-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: urueta_db
-- ------------------------------------------------------
-- Server version	8.0.43

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group`
--

LOCK TABLES `auth_group` WRITE;
/*!40000 ALTER TABLE `auth_group` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group_permissions`
--

LOCK TABLES `auth_group_permissions` WRITE;
/*!40000 ALTER TABLE `auth_group_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_permission`
--

LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
INSERT INTO `auth_permission` VALUES (1,'Can add log entry',1,'add_logentry'),(2,'Can change log entry',1,'change_logentry'),(3,'Can delete log entry',1,'delete_logentry'),(4,'Can view log entry',1,'view_logentry'),(5,'Can add permission',3,'add_permission'),(6,'Can change permission',3,'change_permission'),(7,'Can delete permission',3,'delete_permission'),(8,'Can view permission',3,'view_permission'),(9,'Can add group',2,'add_group'),(10,'Can change group',2,'change_group'),(11,'Can delete group',2,'delete_group'),(12,'Can view group',2,'view_group'),(13,'Can add user',4,'add_user'),(14,'Can change user',4,'change_user'),(15,'Can delete user',4,'delete_user'),(16,'Can view user',4,'view_user'),(17,'Can add content type',5,'add_contenttype'),(18,'Can change content type',5,'change_contenttype'),(19,'Can delete content type',5,'delete_contenttype'),(20,'Can view content type',5,'view_contenttype'),(21,'Can add session',6,'add_session'),(22,'Can change session',6,'change_session'),(23,'Can delete session',6,'delete_session'),(24,'Can view session',6,'view_session'),(25,'Can add producto',7,'add_producto'),(26,'Can change producto',7,'change_producto'),(27,'Can delete producto',7,'delete_producto'),(28,'Can view producto',7,'view_producto'),(29,'Can add vehículo',8,'add_vehiculo'),(30,'Can change vehículo',8,'change_vehiculo'),(31,'Can delete vehículo',8,'delete_vehiculo'),(32,'Can view vehículo',8,'view_vehiculo'),(33,'Can add Código de verificación',9,'add_codigoverificacion'),(34,'Can change Código de verificación',9,'change_codigoverificacion'),(35,'Can delete Código de verificación',9,'delete_codigoverificacion'),(36,'Can view Código de verificación',9,'view_codigoverificacion'),(37,'Can add Solicitud',10,'add_solicitud'),(38,'Can change Solicitud',10,'change_solicitud'),(39,'Can delete Solicitud',10,'delete_solicitud'),(40,'Can view Solicitud',10,'view_solicitud'),(41,'Can add Movimiento de inventario',11,'add_movimientoinventario'),(42,'Can change Movimiento de inventario',11,'change_movimientoinventario'),(43,'Can delete Movimiento de inventario',11,'delete_movimientoinventario'),(44,'Can view Movimiento de inventario',11,'view_movimientoinventario');
/*!40000 ALTER TABLE `auth_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user`
--

DROP TABLE IF EXISTS `auth_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `password` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `first_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user`
--

LOCK TABLES `auth_user` WRITE;
/*!40000 ALTER TABLE `auth_user` DISABLE KEYS */;
INSERT INTO `auth_user` VALUES (1,'pbkdf2_sha256$1200000$gL9cf8pLkkxXko1zmvOQEB$g/EUColtiWhR8I6+rKWMiyc3u/clP2BwpVZ/tTSFSYk=','2026-05-17 03:27:44.021684',1,'admin','','','danielpereiralopez3@gmail.com',1,1,'2026-05-10 02:55:10.537016'),(2,'pbkdf2_sha256$1200000$BqUxqJhUpyJjtN6GokeCvd$5UeDak/SiELQJxH8SOZtDX+x9VRMgvy6HovEesY5l3M=','2026-05-10 03:21:09.836836',0,'alejandro','','','fontalvoalejandro88@gmail.com',0,1,'2026-05-10 03:18:14.202576'),(3,'pbkdf2_sha256$1200000$fBpJqZg2fInr2bo4KQS48J$NEnzN4jU3Le5U+tFyA6d+F11wlOcoFpnEzoQgWPYaMs=','2026-05-10 12:16:13.962360',0,'fundacion','','','fundacionmanitasunidas56@gmail.com',0,1,'2026-05-10 12:15:44.497312'),(4,'pbkdf2_sha256$1200000$1LIXxmAwKR0jTb97G0g2nR$wVEZRtj2m7CeAZ/0WLq2+IokaFMlhlAw/96NrgvQoJs=','2026-05-17 00:28:35.401809',0,'cristian','','','hackercristian434@gmail.com',0,1,'2026-05-10 12:59:37.449931'),(5,'pbkdf2_sha256$1200000$ZRiiEYltJLUSpDXgNXX7pJ$eqI6QqCSKSojv9eBUDIBoQ1wbcC9Tby8ryG7qNT8V08=','2026-05-11 13:18:16.307481',0,'shiara','','','sharapaort@gmail.com',0,1,'2026-05-11 13:14:13.889375');
/*!40000 ALTER TABLE `auth_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_groups`
--

DROP TABLE IF EXISTS `auth_user_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_groups` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`),
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_groups`
--

LOCK TABLES `auth_user_groups` WRITE;
/*!40000 ALTER TABLE `auth_user_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_user_permissions`
--

DROP TABLE IF EXISTS `auth_user_user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_user_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_user_permissions`
--

LOCK TABLES `auth_user_user_permissions` WRITE;
/*!40000 ALTER TABLE `auth_user_user_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_user_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `crud_app_codigoverificacion`
--

DROP TABLE IF EXISTS `crud_app_codigoverificacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `crud_app_codigoverificacion` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `username` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(256) COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigo` varchar(6) COLLATE utf8mb4_unicode_ci NOT NULL,
  `creado_el` datetime(6) NOT NULL,
  `intentos` smallint unsigned NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `crud_app_codigoverificacion_chk_1` CHECK ((`intentos` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `crud_app_codigoverificacion`
--

LOCK TABLES `crud_app_codigoverificacion` WRITE;
/*!40000 ALTER TABLE `crud_app_codigoverificacion` DISABLE KEYS */;
/*!40000 ALTER TABLE `crud_app_codigoverificacion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `crud_app_movimientoinventario`
--

DROP TABLE IF EXISTS `crud_app_movimientoinventario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `crud_app_movimientoinventario` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `tipo` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cantidad` int unsigned NOT NULL,
  `placa` varchar(6) COLLATE utf8mb4_unicode_ci NOT NULL,
  `servicio` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `observacion` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha` datetime(6) NOT NULL,
  `producto_id` bigint DEFAULT NULL,
  `registrado_por_id` int DEFAULT NULL,
  `solicitud_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `crud_app_movimientoi_registrado_por_id_74e9d96f_fk_auth_user` (`registrado_por_id`),
  KEY `crud_app_movimientoi_solicitud_id_976f052e_fk_crud_app_` (`solicitud_id`),
  KEY `crud_app_movimientoi_producto_id_698d5f36_fk_crud_app_` (`producto_id`),
  CONSTRAINT `crud_app_movimientoi_producto_id_698d5f36_fk_crud_app_` FOREIGN KEY (`producto_id`) REFERENCES `crud_app_producto` (`id`),
  CONSTRAINT `crud_app_movimientoi_registrado_por_id_74e9d96f_fk_auth_user` FOREIGN KEY (`registrado_por_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `crud_app_movimientoi_solicitud_id_976f052e_fk_crud_app_` FOREIGN KEY (`solicitud_id`) REFERENCES `crud_app_solicitud` (`id`),
  CONSTRAINT `crud_app_movimientoinventario_chk_1` CHECK ((`cantidad` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `crud_app_movimientoinventario`
--

LOCK TABLES `crud_app_movimientoinventario` WRITE;
/*!40000 ALTER TABLE `crud_app_movimientoinventario` DISABLE KEYS */;
INSERT INTO `crud_app_movimientoinventario` VALUES (5,'entrada',20,'','','Producto nuevo ingresado al inventario','2026-05-14 21:03:44.434058',NULL,1,NULL),(6,'salida',2,'AAA111','mecanica','etsaban desgastadas','2026-05-14 21:07:38.163537',NULL,1,1),(7,'salida',3,'AAA999','electrico','etsaban desgastadas','2026-05-14 21:13:37.149531',NULL,1,4),(8,'salida',2,'BBB222','electrico','','2026-05-15 05:52:31.814484',NULL,1,2),(12,'entrada',2,'','','Entrada adicional de stock','2026-05-15 19:26:43.130910',NULL,1,NULL),(13,'entrada',6,'','','Producto nuevo ingresado al inventario','2026-05-15 21:34:36.189718',4,1,NULL),(14,'entrada',15,'','','Producto nuevo ingresado al inventario','2026-05-17 03:38:50.087340',5,1,NULL);
/*!40000 ALTER TABLE `crud_app_movimientoinventario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `crud_app_producto`
--

DROP TABLE IF EXISTS `crud_app_producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `crud_app_producto` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `creado_el` datetime(6) NOT NULL,
  `cantidad` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `crud_app_producto_chk_1` CHECK ((`cantidad` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `crud_app_producto`
--

LOCK TABLES `crud_app_producto` WRITE;
/*!40000 ALTER TABLE `crud_app_producto` DISABLE KEYS */;
INSERT INTO `crud_app_producto` VALUES (4,'llanta','no te caes',400000.00,'2026-05-15 21:34:36.180899',6),(5,'aceite','viscoso',40000.00,'2026-05-17 03:38:50.038685',15);
/*!40000 ALTER TABLE `crud_app_producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `crud_app_solicitud`
--

DROP TABLE IF EXISTS `crud_app_solicitud`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `crud_app_solicitud` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telefono` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `placa` varchar(6) COLLATE utf8mb4_unicode_ci NOT NULL,
  `modelo` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `anio` int unsigned NOT NULL,
  `servicio` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_pedida` date NOT NULL,
  `hora_pedida` time(6) NOT NULL,
  `fecha_admin` date DEFAULT NULL,
  `hora_admin` time(6) DEFAULT NULL,
  `estado` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `creada_el` datetime(6) NOT NULL,
  `actualizada` datetime(6) NOT NULL,
  `usuario_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `crud_app_solicitud_usuario_id_746e526c_fk_auth_user_id` (`usuario_id`),
  CONSTRAINT `crud_app_solicitud_usuario_id_746e526c_fk_auth_user_id` FOREIGN KEY (`usuario_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `crud_app_solicitud_chk_1` CHECK ((`anio` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `crud_app_solicitud`
--

LOCK TABLES `crud_app_solicitud` WRITE;
/*!40000 ALTER TABLE `crud_app_solicitud` DISABLE KEYS */;
INSERT INTO `crud_app_solicitud` VALUES (1,'cristian','3046522601','AAA111','toyota',2011,'mecanica','','2026-05-10','13:00:00.000000','2026-05-12','13:00:00.000000','terminada','2026-05-10 13:38:08.890957','2026-05-14 21:09:40.729004',4),(2,'dina','3135860180','BBB222','toyota',2006,'electrico','fhhf','2026-05-11','14:00:00.000000','2026-05-11','16:00:00.000000','terminada','2026-05-10 14:01:45.513122','2026-05-15 05:52:49.067749',4),(3,'Shiara Padilla','3042070120','EKV912','Susuki',2008,'mecanica','','2026-05-11','09:16:00.000000','2026-05-11','10:20:00.000000','rechazada','2026-05-11 13:16:32.064457','2026-05-11 13:18:38.678342',5),(4,'cristian','3046522601','AAA999','toyota',2019,'electrico','dfadf','2026-05-14','08:00:00.000000','2026-05-14','09:00:00.000000','terminada','2026-05-14 21:00:53.146879','2026-05-14 21:14:06.697615',4),(5,'cristian','3046522601','FAF333','toyota',2020,'electrico','sadad','2026-05-16','10:00:00.000000','2026-05-15','10:30:00.000000','terminada','2026-05-15 06:00:43.398996','2026-05-15 06:14:28.443095',4),(6,'cristian','3046522601','FAF666','toyota',2020,'mecanica','','2026-05-16','11:00:00.000000',NULL,NULL,'espera','2026-05-15 21:32:45.936597','2026-05-15 21:32:45.936635',4);
/*!40000 ALTER TABLE `crud_app_solicitud` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `crud_app_vehiculo`
--

DROP TABLE IF EXISTS `crud_app_vehiculo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `crud_app_vehiculo` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `placa` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_entrada` date NOT NULL,
  `fecha_salida` date DEFAULT NULL,
  `observaciones` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `trabajo` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `responsable` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `crud_app_vehiculo`
--

LOCK TABLES `crud_app_vehiculo` WRITE;
/*!40000 ALTER TABLE `crud_app_vehiculo` DISABLE KEYS */;
/*!40000 ALTER TABLE `crud_app_vehiculo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_admin_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext COLLATE utf8mb4_unicode_ci,
  `object_repr` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `action_flag` smallint unsigned NOT NULL,
  `change_message` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `django_admin_log_chk_1` CHECK ((`action_flag` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `django_admin_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` VALUES (1,'admin','logentry'),(2,'auth','group'),(3,'auth','permission'),(4,'auth','user'),(5,'contenttypes','contenttype'),(9,'crud_app','codigoverificacion'),(11,'crud_app','movimientoinventario'),(7,'crud_app','producto'),(10,'crud_app','solicitud'),(8,'crud_app','vehiculo'),(6,'sessions','session');
/*!40000 ALTER TABLE `django_content_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_migrations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `app` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES (1,'contenttypes','0001_initial','2026-05-10 02:51:06.771276'),(2,'auth','0001_initial','2026-05-10 02:51:08.215407'),(3,'admin','0001_initial','2026-05-10 02:51:08.550007'),(4,'admin','0002_logentry_remove_auto_add','2026-05-10 02:51:08.565551'),(5,'admin','0003_logentry_add_action_flag_choices','2026-05-10 02:51:08.582380'),(6,'contenttypes','0002_remove_content_type_name','2026-05-10 02:51:08.811023'),(7,'auth','0002_alter_permission_name_max_length','2026-05-10 02:51:08.954357'),(8,'auth','0003_alter_user_email_max_length','2026-05-10 02:51:09.000909'),(9,'auth','0004_alter_user_username_opts','2026-05-10 02:51:09.014750'),(10,'auth','0005_alter_user_last_login_null','2026-05-10 02:51:09.143771'),(11,'auth','0006_require_contenttypes_0002','2026-05-10 02:51:09.153020'),(12,'auth','0007_alter_validators_add_error_messages','2026-05-10 02:51:09.175984'),(13,'auth','0008_alter_user_username_max_length','2026-05-10 02:51:09.341469'),(14,'auth','0009_alter_user_last_name_max_length','2026-05-10 02:51:09.497833'),(15,'auth','0010_alter_group_name_max_length','2026-05-10 02:51:09.545493'),(16,'auth','0011_update_proxy_permissions','2026-05-10 02:51:09.565152'),(17,'auth','0012_alter_user_first_name_max_length','2026-05-10 02:51:09.728938'),(18,'crud_app','0001_initial','2026-05-10 02:51:09.777144'),(19,'crud_app','0002_vehiculo','2026-05-10 02:51:09.824638'),(20,'crud_app','0003_alter_producto_options_alter_vehiculo_options_and_more','2026-05-10 02:51:09.954071'),(21,'sessions','0001_initial','2026-05-10 02:51:10.034622'),(22,'crud_app','0004_codigoverificacion','2026-05-10 12:52:55.498576'),(23,'crud_app','0005_solicitud','2026-05-10 13:12:40.146159'),(24,'crud_app','0006_alter_solicitud_options_movimientoinventario','2026-05-14 03:02:17.412332'),(25,'crud_app','0007_movimientoinventario_solicitud_and_more','2026-05-14 20:44:17.012484');
/*!40000 ALTER TABLE `django_migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_session` (
  `session_key` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `session_data` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_session`
--

LOCK TABLES `django_session` WRITE;
/*!40000 ALTER TABLE `django_session` DISABLE KEYS */;
INSERT INTO `django_session` VALUES ('3gg4eo3qxyr16xy2vphf36vzrist5ax4','.eJxVjE0OgjAUBu_y1qZpS0t5LN17hubrn0UNJBRWxrsbEha6nZnMmzz2rfq95dVPiUZSdPllAfGZ50OkB-b7IuIyb-sUxJGI0zZxW1J-Xc_2b1DRKo0kO9bZdWYoJmsnAWUKG8PcD6UAnXPBMnpYF2Lqow4KFkqVNDhIGZk-X9EQN9U:1wNMRT:7igGa0B7kRESUap_0RpiqJbutR74_7-d5zG9u6k75XM','2026-05-14 11:08:55.420055'),('dujyvverl4ta2y36gsas6h9dor6c5k4k','.eJxVjE0OgjAUBu_y1qZpS0t5LN17hubrn0UNJBRWxrsbEha6nZnMmzz2rfq95dVPiUZSdPllAfGZ50OkB-b7IuIyb-sUxJGI0zZxW1J-Xc_2b1DRKo0kO9bZdWYoJmsnAWUKG8PcD6UAnXPBMnpYF2Lqow4KFkqVNDhIGZk-X9EQN9U:1wNGtt:CMPSVQHwTZ3x79gqo-zEyDlkFHf1UdkG3NlLYdf1P-c','2026-05-14 05:13:53.096801'),('juno8y7b33exbho3imxlw0jlzbh89ua7','.eJxVjE0OgjAUBu_y1qZpS0t5LN17hubrn0UNJBRWxrsbEha6nZnMmzz2rfq95dVPiUZSdPllAfGZ50OkB-b7IuIyb-sUxJGI0zZxW1J-Xc_2b1DRKo0kO9bZdWYoJmsnAWUKG8PcD6UAnXPBMnpYF2Lqow4KFkqVNDhIGZk-X9EQN9U:1wM4OX:yS9t2CEjJcMVWBraWM973kWm5iRM8SCwvo91qrX_V1M','2026-05-10 21:40:33.581264'),('oyf3cnwr0beeghqpd18ctd30ek13d5w0','.eJxVjMsOgjAQAP9lz6Zptw9ajt79BtLuLhY1kFA4Gf_dkHDQ68xk3jDkfavD3mQdJoYeHFx-Wcn0lPkQ_MjzfVG0zNs6FXUk6rRN3RaW1_Vs_wY1two9RM3otEfttWVO1CE6pCDRdJajHz0bskEKEYsdUwrFaUNpxIDZSBL4fAHFAjej:1wNlp1:uwpSU1OgU_PRZGHW3F_XArNtlfQkwQmEYJ5bNLtQ1HQ','2026-05-15 14:14:55.854096');
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-05-16 23:07:09
