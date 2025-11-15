-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: rumbo
-- ------------------------------------------------------
-- Server version	8.0.41

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `career_profile`
--

DROP TABLE IF EXISTS `career_profile`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `career_profile` (
  `user_id` varchar(36) NOT NULL,
  `interests` text,
  `skills` text,
  `suggested_careers` text,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`),
  CONSTRAINT `fk_career_profile_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `career_profile`
--

LOCK TABLES `career_profile` WRITE;
/*!40000 ALTER TABLE `career_profile` DISABLE KEYS */;
/*!40000 ALTER TABLE `career_profile` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `comments`
--

DROP TABLE IF EXISTS `comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `comments` (
  `id` int NOT NULL AUTO_INCREMENT,
  `post_id` int DEFAULT NULL,
  `author_id` varchar(36) DEFAULT NULL,
  `content` text NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`),
  KEY `fk_comments_author` (`author_id`),
  KEY `fk_comments_post` (`post_id`),
  CONSTRAINT `fk_comments_author` FOREIGN KEY (`author_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comments`
--

LOCK TABLES `comments` WRITE;
/*!40000 ALTER TABLE `comments` DISABLE KEYS */;
/*!40000 ALTER TABLE `comments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `favorites`
--

DROP TABLE IF EXISTS `favorites`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `favorites` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` varchar(36) DEFAULT NULL,
  `post_id` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`),
  UNIQUE KEY `user_id` (`user_id`,`post_id`),
  KEY `fk_favorites_post` (`post_id`),
  CONSTRAINT `fk_favorites_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `favorites`
--

LOCK TABLES `favorites` WRITE;
/*!40000 ALTER TABLE `favorites` DISABLE KEYS */;
INSERT INTO `favorites` VALUES (9,'123e4567-e89b-12d3-a456-426614174001',1,'2025-11-13 06:56:42');
/*!40000 ALTER TABLE `favorites` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `likes`
--

DROP TABLE IF EXISTS `likes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `likes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` varchar(36) DEFAULT NULL,
  `post_id` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`),
  UNIQUE KEY `user_id` (`user_id`,`post_id`),
  KEY `fk_likes_post` (`post_id`),
  CONSTRAINT `fk_likes_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `likes`
--

LOCK TABLES `likes` WRITE;
/*!40000 ALTER TABLE `likes` DISABLE KEYS */;
INSERT INTO `likes` VALUES (11,'123e4567-e89b-12d3-a456-426614174001',2,'2025-10-25 21:07:48'),(13,'123e4567-e89b-12d3-a456-426614174000',2,'2025-10-27 04:12:01'),(19,'123e4567-e89b-12d3-a456-426614174001',1,'2025-11-13 06:56:39');
/*!40000 ALTER TABLE `likes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `post_tags`
--

DROP TABLE IF EXISTS `post_tags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `post_tags` (
  `post_id` int NOT NULL,
  `tag_id` int NOT NULL,
  PRIMARY KEY (`post_id`,`tag_id`),
  KEY `tag_id` (`tag_id`),
  CONSTRAINT `post_tags_ibfk_2` FOREIGN KEY (`tag_id`) REFERENCES `tags` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `post_tags`
--

LOCK TABLES `post_tags` WRITE;
/*!40000 ALTER TABLE `post_tags` DISABLE KEYS */;
INSERT INTO `post_tags` VALUES (1,1),(2,1),(16,2),(1,7),(2,10),(1,17),(1,18),(2,20),(2,22);
/*!40000 ALTER TABLE `post_tags` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `posts`
--

DROP TABLE IF EXISTS `posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `posts` (
  `id` int NOT NULL AUTO_INCREMENT,
  `author_id` varchar(36) DEFAULT NULL,
  `title` varchar(200) NOT NULL,
  `content` text,
  `media_url` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `likes_count` int unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`),
  KEY `fk_posts_author` (`author_id`),
  CONSTRAINT `fk_posts_author` FOREIGN KEY (`author_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `posts`
--

LOCK TABLES `posts` WRITE;
/*!40000 ALTER TABLE `posts` DISABLE KEYS */;
INSERT INTO `posts` VALUES (1,'123e4567-e89b-12d3-a456-426614174000','¿Cómo empezar a programar?','Quisiera consejos para aprender programación desde cero.','https://res.cloudinary.com/de8qn7bm1/image/upload/v1760678715/imagen-vectorial_ssvqdy.webp','2025-10-17 05:30:29','2025-10-17 05:30:29',1),(2,'123e4567-e89b-12d3-a456-426614174001','Recursos para aprender JavaScript','Aquí comparto algunos recursos útiles para aprender JS.','https://res.cloudinary.com/de8qn7bm1/image/upload/v1760678741/500_333_wjo2tu.webp','2025-10-17 05:30:29','2025-10-17 05:30:29',2);
/*!40000 ALTER TABLE `posts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reports`
--

DROP TABLE IF EXISTS `reports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reports` (
  `id` int NOT NULL AUTO_INCREMENT,
  `reporter_id` varchar(36) DEFAULT NULL,
  `post_id` int DEFAULT NULL,
  `reason` text NOT NULL,
  `status` varchar(20) DEFAULT 'pendiente',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`),
  KEY `fk_reports_reporter` (`reporter_id`),
  KEY `fk_reports_post` (`post_id`),
  CONSTRAINT `fk_reports_reporter` FOREIGN KEY (`reporter_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `reports_chk_1` CHECK ((`status` in (_utf8mb4'pendiente',_utf8mb4'revisado',_utf8mb4'descartado')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reports`
--

LOCK TABLES `reports` WRITE;
/*!40000 ALTER TABLE `reports` DISABLE KEYS */;
/*!40000 ALTER TABLE `reports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tag_categories`
--

DROP TABLE IF EXISTS `tag_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tag_categories` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `description` text,
  `color` varchar(7) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tag_categories`
--

LOCK TABLES `tag_categories` WRITE;
/*!40000 ALTER TABLE `tag_categories` DISABLE KEYS */;
INSERT INTO `tag_categories` VALUES (1,'Áreas','Relacionan publicaciones con un campo general de estudio.','#800020'),(2,'Tipo de publicación','Define qué clase de contenido es.','#001F3F'),(3,'Tema educativo / académico','Contexto dentro de la vida universitaria.','#7F8C8D'),(4,'Habilidad o aptitud','Representa capacidades personales.','#6E4B3A'),(5,'Interés personal','Temas que reflejan afinidad o motivación personal.','#2C3E50'),(6,'Tests / Resultados','Etiquetas específicas para el sistema vocacional.','#5D6D7E');
/*!40000 ALTER TABLE `tag_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tags`
--

DROP TABLE IF EXISTS `tags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tags` (
  `id` int NOT NULL AUTO_INCREMENT,
  `category_id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`),
  KEY `category_id` (`category_id`),
  CONSTRAINT `tags_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `tag_categories` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tags`
--

LOCK TABLES `tags` WRITE;
/*!40000 ALTER TABLE `tags` DISABLE KEYS */;
INSERT INTO `tags` VALUES (1,1,'Tecnología'),(2,1,'Salud'),(3,1,'Negocios'),(4,1,'Arte y Diseño'),(5,1,'Ciencias Sociales'),(6,1,'Ciencias Naturales'),(7,2,'Duda'),(8,2,'Consejo'),(9,2,'Noticia'),(10,2,'Recurso'),(11,2,'Test'),(12,2,'Opinión'),(13,3,'Beca'),(14,3,'Examen'),(15,3,'Inscripción'),(16,3,'Servicio Social'),(17,3,'Proyecto'),(18,3,'Evento'),(19,4,'Liderazgo'),(20,4,'Creatividad'),(21,4,'Análisis'),(22,4,'Comunicación'),(23,4,'Organización'),(24,5,'Emprendimiento'),(25,5,'Innovación'),(26,5,'Medio ambiente'),(27,5,'Docencia'),(28,5,'Ciencia'),(29,6,'Vocacional'),(30,6,'Personalidad'),(31,6,'Aptitudes'),(32,6,'Resultado Técnico'),(33,6,'Resultado Social');
/*!40000 ALTER TABLE `tags` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_test_results`
--

DROP TABLE IF EXISTS `user_test_results`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_test_results` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` varchar(36) DEFAULT NULL,
  `test_id` int DEFAULT NULL,
  `score` decimal(5,2) DEFAULT NULL,
  `completed_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`),
  KEY `fk_user_test_results_user` (`user_id`),
  KEY `fk_user_test_results_test` (`test_id`),
  CONSTRAINT `fk_user_test_results_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_test_results`
--

LOCK TABLES `user_test_results` WRITE;
/*!40000 ALTER TABLE `user_test_results` DISABLE KEYS */;
INSERT INTO `user_test_results` VALUES (4,'123e4567-e89b-12d3-a456-426614174000',1,33.33,'2025-11-15 20:40:27'),(5,'123e4567-e89b-12d3-a456-426614174000',1,13.33,'2025-11-15 20:44:04'),(6,'123e4567-e89b-12d3-a456-426614174000',2,100.00,'2025-11-15 21:27:05'),(7,'123e4567-e89b-12d3-a456-426614174000',2,50.00,'2025-11-15 21:30:41');
/*!40000 ALTER TABLE `user_test_results` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` varchar(36) NOT NULL,
  `username` varchar(100) NOT NULL,
  `full_name` varchar(20) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` char(64) NOT NULL,
  `role` varchar(20) NOT NULL,
  `bio` text,
  `avatar_url` text,
  `banner_url` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`),
  CONSTRAINT `users_chk_1` CHECK ((`role` in (_utf8mb4'estudiante',_utf8mb4'profesor',_utf8mb4'normal',_utf8mb4'egresado',_utf8mb4'docente',_utf8mb4'explorando')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES ('123e4567-e89b-12d3-a456-426614174000','juanperez','Juan Pérez Cabra 66','juan@example.com','8a90d6c49320ca051506f337e9e8a04566cff908b06822a5acecc0f7aaeb442f','estudiante','Me gusta aprender programación jeje','https://res.cloudinary.com/de8qn7bm1/image/upload/v1762753302/wt7fotonzw9shbknn4uz.png','https://res.cloudinary.com/de8qn7bm1/image/upload/v1762753205/lrm5kzu6hnc4empoa9wk.png','2025-10-17 05:28:46'),('123e4567-e89b-12d3-a456-426614174001','mariagomez','María Gómez','maria@example.com','b8e70354ba6d993f69d706c70cf8a20b0bfe2c256228f27df99f8a7f1ea3be29','profesor','Apasionada por la enseñanza.','https://res.cloudinary.com/de8qn7bm1/image/upload/v1760678630/2-5_vtabjy.webp','https://static.helpjuice.com/helpjuice_production/uploads/upload/image/7553/direct/1654036028212-1100x300.png','2025-10-17 05:28:46');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'rumbo'
--

--
-- Dumping routines for database 'rumbo'
--
/*!50003 DROP PROCEDURE IF EXISTS `spChangePassword` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `spChangePassword`(
    IN p_correo VARCHAR(255),
    IN p_nueva_contrasena VARCHAR(255)
)
BEGIN
    DECLARE user_id VARCHAR(36);
    
    -- Obtener el ID del usuario por correo
    SELECT id INTO user_id FROM users WHERE email = p_correo;
    
    -- Verificar si el usuario existe
    IF user_id IS NOT NULL THEN
        -- Actualizar la contraseña (usando SHA2 como en tu sp_create_user)
        UPDATE users 
        SET password = SHA2(p_nueva_contrasena, 256),
            created_at = CURRENT_TIMESTAMP
        WHERE id = user_id;
        
        SELECT 'Contraseña actualizada correctamente' AS mensaje;
    ELSE
        SELECT 'Usuario no encontrado' AS mensaje;
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `spCheckUserExists` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `spCheckUserExists`(
    IN p_username VARCHAR(100),
    IN p_email VARCHAR(150)
)
BEGIN
    DECLARE v_exists INT DEFAULT 0;

    SELECT 
        COUNT(*) INTO v_exists
    FROM users
    WHERE username = p_username OR email = p_email;

    -- Retornamos un valor: 1 si existe, 0 si no
    SELECT v_exists AS user_exists;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `spCreateUser` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `spCreateUser`(
    IN p_username VARCHAR(100),
    IN p_email VARCHAR(150),
    IN p_password CHAR(64),
    IN p_role VARCHAR(20)
)
BEGIN
    DECLARE v_default_avatar TEXT DEFAULT 'https://res.cloudinary.com/de8qn7bm1/image/upload/v1762320292/Default_pfp.svg_j0obpx.png';
    DECLARE v_full_name VARCHAR(150);

    -- Generar un nombre por defecto basado en el username y un número aleatorio
    SET v_full_name = CONCAT(UCASE(LEFT(p_username, 1)), SUBSTRING(p_username, 2), '_', FLOOR(RAND() * 10000));

    INSERT INTO users (
        id,
        username,
        full_name,
        email,
        password,
        role,
        bio,
        avatar_url,
        banner_url,
        created_at
    )
    VALUES (
        UUID(),
        p_username,
        v_full_name,
        p_email,
        SHA2(p_password, 256),
        p_role,
        'Sin biografía.',
        v_default_avatar,
        NULL,
        NOW()
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `spGetTags` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `spGetTags`()
BEGIN
    SELECT 
        tc.id AS category_id,
        tc.name AS category_name,
        tc.description AS category_description,
        tc.color AS category_color,
        JSON_ARRAYAGG(
            JSON_OBJECT(
                'id', t.id,
                'name', t.name
            )
        ) AS etiquetas
    FROM tag_categories tc
    LEFT JOIN tags t ON t.category_id = tc.id
    GROUP BY tc.id, tc.name, tc.description, tc.color
    ORDER BY tc.id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `spGetUserContent` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `spGetUserContent`(
    IN filtro VARCHAR(50),
    IN usuario_id_perfil CHAR(36),
    IN usuario_id_sesion CHAR(36)
)
BEGIN
    IF filtro IS NULL OR filtro = '' OR filtro = 'todos' THEN
        SELECT 
            p.id,
            u.id AS author_id,
            u.username AS author_username,
            u.full_name AS author_full_name,
            u.avatar_url AS author_image,
            p.title,
            p.content,
            p.media_url,
            p.likes_count,
            EXISTS(SELECT 1 FROM likes l WHERE l.post_id = p.id AND l.user_id = usuario_id_sesion) AS liked_by_user,
            EXISTS(SELECT 1 FROM favorites f WHERE f.post_id = p.id AND f.user_id = usuario_id_sesion) AS favorited_by_user,
            JSON_ARRAYAGG(
				JSON_OBJECT(
					'text', t.name,
					'color', tc.color,
					'category', tc.name
				)
			) AS tags
        FROM posts p
        LEFT JOIN users u ON p.author_id = u.id
        LEFT JOIN post_tags pt ON p.id = pt.post_id
        LEFT JOIN tags t ON pt.tag_id = t.id
        LEFT JOIN tag_categories tc ON t.category_id = tc.id
        GROUP BY p.id, u.id, u.username, u.full_name, u.avatar_url;

    ELSEIF filtro = 'publicaciones_propias' THEN
        SELECT 
            p.id,
            u.id AS author_id,
            u.username AS author_username,
            u.full_name AS author_full_name,
            u.avatar_url AS author_image,
            p.title,
            p.content,
            p.media_url,
            p.likes_count,
            EXISTS(SELECT 1 FROM likes l WHERE l.post_id = p.id AND l.user_id = usuario_id_sesion) AS liked_by_user,
            EXISTS(SELECT 1 FROM favorites f WHERE f.post_id = p.id AND f.user_id = usuario_id_sesion) AS favorited_by_user,
            JSON_ARRAYAGG(
				JSON_OBJECT(
					'text', t.name,
					'color', tc.color,
					'category', tc.name
				)
			) AS tags
        FROM posts p
        LEFT JOIN users u ON p.author_id = u.id
        LEFT JOIN post_tags pt ON p.id = pt.post_id
        LEFT JOIN tags t ON pt.tag_id = t.id
        LEFT JOIN tag_categories tc ON t.category_id = tc.id
        WHERE p.author_id = usuario_id_perfil
        GROUP BY p.id, u.id, u.username, u.full_name, u.avatar_url;

    ELSEIF filtro = 'likes' THEN
        SELECT 
            p.id,
            u.id AS author_id,
            u.username AS author_username,
            u.full_name AS author_full_name,
            u.avatar_url AS author_image,
            p.title,
            p.content,
            p.media_url,
            p.likes_count,
            EXISTS(SELECT 1 FROM likes l WHERE l.post_id = p.id AND l.user_id = usuario_id_sesion) AS liked_by_user,
            EXISTS(SELECT 1 FROM favorites f WHERE f.post_id = p.id AND f.user_id = usuario_id_sesion) AS favorited_by_user,
            JSON_ARRAYAGG(
				JSON_OBJECT(
					'text', t.name,
					'color', tc.color,
					'category', tc.name
				)
			) AS tags
        FROM likes l
        JOIN posts p ON l.post_id = p.id
        LEFT JOIN users u ON p.author_id = u.id
        LEFT JOIN post_tags pt ON p.id = pt.post_id
        LEFT JOIN tags t ON pt.tag_id = t.id
        LEFT JOIN tag_categories tc ON t.category_id = tc.id
        WHERE l.user_id = usuario_id_perfil
        GROUP BY p.id, u.id, u.username, u.full_name, u.avatar_url;

    ELSEIF filtro = 'favoritos' THEN
        SELECT 
            p.id,
            u.id AS author_id,
            u.username AS author_username,
            u.full_name AS author_full_name,
            u.avatar_url AS author_image,
            p.title,
            p.content,
            p.media_url,
            p.likes_count,
            EXISTS(SELECT 1 FROM likes l WHERE l.post_id = p.id AND l.user_id = usuario_id_sesion) AS liked_by_user,
            EXISTS(SELECT 1 FROM favorites f WHERE f.post_id = p.id AND f.user_id = usuario_id_sesion) AS favorited_by_user,
            JSON_ARRAYAGG(
				JSON_OBJECT(
					'text', t.name,
					'color', tc.color,
					'category', tc.name
				)
			) AS tags
        FROM favorites f
        JOIN posts p ON f.post_id = p.id
        LEFT JOIN users u ON p.author_id = u.id
        LEFT JOIN post_tags pt ON p.id = pt.post_id
        LEFT JOIN tags t ON pt.tag_id = t.id
        LEFT JOIN tag_categories tc ON t.category_id = tc.id
        WHERE f.user_id = usuario_id_perfil
        GROUP BY p.id, u.id, u.username, u.full_name, u.avatar_url;

    ELSEIF filtro = 'comentarios' THEN
        -- Sin cambios aquí
        SELECT 
            c.id AS comment_id,
            u.id AS author_id,
            u.username AS author_username,
            u.full_name AS author_full_name,
            u.avatar_url AS author_image,
            c.post_id,
            c.content AS comment_content,
            p.title AS post_title,
            u2.username AS post_author_username,
            u2.full_name AS post_author_full_name,
            u2.avatar_url AS post_author_image,
            p.likes_count,
            EXISTS(SELECT 1 FROM likes l WHERE l.post_id = p.id AND l.user_id = usuario_id_sesion) AS liked_by_user,
            EXISTS(SELECT 1 FROM favorites f WHERE f.post_id = p.id AND f.user_id = usuario_id_sesion) AS favorited_by_user
        FROM comments c
        JOIN posts p ON c.post_id = p.id
        LEFT JOIN users u ON c.author_id = u.id
        LEFT JOIN users u2 ON p.author_id = u2.id
        WHERE c.author_id = usuario_id_perfil;

    ELSE
        SELECT 'Filtro no válido' AS mensaje;
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `spGetUserData` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `spGetUserData`(
    IN p_identificador VARCHAR(255)
)
BEGIN
    SELECT id, username, full_name, email, role, bio, avatar_url, created_at, banner_url
    FROM users
    WHERE id = p_identificador OR email = p_identificador OR username = p_identificador
    LIMIT 1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `spGetUserTests` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `spGetUserTests`(
    IN p_user_id VARCHAR(36)
)
BEGIN
    SELECT 
        test_id,
        score,
        completed_at
    FROM user_test_results 
    WHERE user_id = p_user_id
    AND (test_id, completed_at) IN (
        SELECT test_id, MAX(completed_at)
        FROM user_test_results 
        WHERE user_id = p_user_id
        GROUP BY test_id
    )
    ORDER BY test_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `spInsertPost` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `spInsertPost`(
    IN p_author_id VARCHAR(36),
    IN p_title VARCHAR(200),
    IN p_content TEXT,
    IN p_media_url TEXT,
    IN p_tag_ids JSON  -- Recibe array JSON: [2, 3]
)
BEGIN
    DECLARE v_post_id BIGINT;
    DECLARE i INT DEFAULT 0;
    DECLARE v_tag_count INT;
    
    -- Insertar el post
    INSERT INTO posts (
        author_id,
        title,
        content,
        media_url,
        created_at,
        updated_at,
        likes_count
    ) VALUES (
        p_author_id,
        p_title,
        p_content,
        p_media_url,
        NOW(),
        NOW(),
        0
    );

    -- Obtener el ID del post insertado
    SET v_post_id = LAST_INSERT_ID();
    
    -- Insertar tags si se proporcionaron
    IF p_tag_ids IS NOT NULL AND JSON_LENGTH(p_tag_ids) > 0 THEN
        SET v_tag_count = JSON_LENGTH(p_tag_ids);
        
        WHILE i < v_tag_count DO
            INSERT INTO post_tags (post_id, tag_id) 
            VALUES (v_post_id, JSON_EXTRACT(p_tag_ids, CONCAT('$[', i, ']')));
            SET i = i + 1;
        END WHILE;
    END IF;

    -- Devuelve el id del post insertado
    SELECT v_post_id AS post_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `spInsertTestResult` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `spInsertTestResult`(
    IN p_user_id VARCHAR(36),
    IN p_test_id INT,
    IN p_score DECIMAL(5,2)
)
BEGIN
    INSERT INTO user_test_results (
        user_id,
        test_id,
        score,
        completed_at
    ) VALUES (
        p_user_id,
        p_test_id,
        p_score,
        NOW()
    );
    
    SELECT 'Resultado guardado correctamente' AS mensaje;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `spLoginUser` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `spLoginUser`(
  IN p_identificador VARCHAR(255),
  IN p_pass_input VARCHAR(255)
)
BEGIN
  SELECT id, username, email, role
  FROM users
  WHERE (email = p_identificador OR username = p_identificador)
    AND password = SHA2(p_pass_input, 256)
  LIMIT 1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `spTogglePostFavorite` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `spTogglePostFavorite`(
    IN userId CHAR(36),
    IN postId BIGINT
)
BEGIN
    DECLARE existing INT;

    -- Verificar si ya existe el favorito
    SELECT COUNT(*) INTO existing 
    FROM favorites 
    WHERE user_id = userId AND post_id = postId;

    -- Si existe, eliminarlo (quitar de favoritos)
    IF existing > 0 THEN
        DELETE FROM favorites WHERE user_id = userId AND post_id = postId;

    -- Si no existe, agregarlo a favoritos
    ELSE
        INSERT INTO favorites (user_id, post_id) VALUES (userId, postId);
    END IF;

    -- Devolver el nuevo estado (si está o no en favoritos)
    SELECT 
        EXISTS(SELECT 1 FROM favorites WHERE user_id = userId AND post_id = postId) AS favorited_by_user;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `spTogglePostLike` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `spTogglePostLike`(
    IN userId CHAR(36),
    IN postId INT
)
BEGIN
    DECLARE existing INT;

    -- Verificar si ya existe el like
    SELECT COUNT(*) INTO existing 
    FROM likes 
    WHERE user_id = userId AND post_id = postId;

    -- Si existe, quitarlo y restar uno al contador
    IF existing > 0 THEN
        DELETE FROM likes WHERE user_id = userId AND post_id = postId;
        UPDATE posts SET likes_count = likes_count - 1 WHERE id = postId;

    -- Si no existe, crearlo y sumar uno al contador
    ELSE
        INSERT INTO likes (user_id, post_id) VALUES (userId, postId);
        UPDATE posts SET likes_count = likes_count + 1 WHERE id = postId;
    END IF;

    -- (Opcional) Devolver el nuevo estado del like
    SELECT 
        EXISTS(SELECT 1 FROM likes WHERE user_id = userId AND post_id = postId) AS liked_by_user,
        (SELECT likes_count FROM posts WHERE id = postId) AS likes_count;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `spUpdateUserProfile` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `spUpdateUserProfile`(
    IN p_id VARCHAR(36),
    IN p_full_name VARCHAR(150),
    IN p_bio TEXT,
    IN p_avatar_url TEXT,
    IN p_banner_url TEXT
)
BEGIN
    UPDATE users
    SET 
        full_name = COALESCE(p_full_name, full_name),
        bio = COALESCE(p_bio, bio),
        avatar_url = COALESCE(p_avatar_url, avatar_url),
        banner_url = COALESCE(p_banner_url, banner_url)
    WHERE id = p_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-11-15 15:44:46
