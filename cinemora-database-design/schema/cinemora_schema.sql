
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
DROP TABLE IF EXISTS `auth_sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_sessions` (
  `token_hash` char(64) NOT NULL,
  `user_id` bigint NOT NULL,
  `expires_at` datetime NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`token_hash`),
  KEY `idx_auth_sessions_user` (`user_id`),
  KEY `idx_auth_sessions_expires` (`expires_at`),
  CONSTRAINT `fk_auth_sessions_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `cinemas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cinemas` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `slug` varchar(80) NOT NULL,
  `name` varchar(100) NOT NULL,
  `city` varchar(32) NOT NULL DEFAULT '临川',
  `district` varchar(32) NOT NULL DEFAULT '',
  `address` varchar(200) NOT NULL DEFAULT '',
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `phone` varchar(32) NOT NULL DEFAULT '',
  `description` varchar(1000) NOT NULL DEFAULT '',
  `facilities` varchar(500) NOT NULL DEFAULT '',
  `accent` varchar(16) NOT NULL DEFAULT '#C08354',
  `sort_order` int NOT NULL DEFAULT '0',
  `status` varchar(16) NOT NULL DEFAULT 'ACTIVE',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_cinemas_slug` (`slug`),
  KEY `idx_cinemas_sort` (`sort_order`,`id`),
  CONSTRAINT `ck_cinemas_status` CHECK ((`status` in (_utf8mb4'ACTIVE',_utf8mb4'INACTIVE')))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `halls`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `halls` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `cinema_id` bigint NOT NULL,
  `name` varchar(64) NOT NULL,
  `hall_type` varchar(64) NOT NULL DEFAULT '标准厅',
  `screen_format` varchar(64) NOT NULL DEFAULT '激光 2D',
  `sound_format` varchar(64) NOT NULL DEFAULT '环绕声',
  `rows_count` tinyint unsigned NOT NULL,
  `cols_count` tinyint unsigned NOT NULL,
  `aisle_after` varchar(100) NOT NULL DEFAULT '',
  `status` varchar(16) NOT NULL DEFAULT 'ACTIVE',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_halls_cinema_name` (`cinema_id`,`name`),
  CONSTRAINT `fk_halls_cinema` FOREIGN KEY (`cinema_id`) REFERENCES `cinemas` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `ck_halls_cols` CHECK ((`cols_count` between 1 and 24)),
  CONSTRAINT `ck_halls_rows` CHECK ((`rows_count` between 1 and 26)),
  CONSTRAINT `ck_halls_status` CHECK ((`status` in (_utf8mb4'ACTIVE',_utf8mb4'INACTIVE')))
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `movies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `movies` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `slug` varchar(80) NOT NULL,
  `edition_no` varchar(8) NOT NULL DEFAULT '',
  `title` varchar(100) NOT NULL,
  `original_title` varchar(160) NOT NULL DEFAULT '',
  `tagline` varchar(200) NOT NULL DEFAULT '',
  `synopsis` text NOT NULL,
  `director` varchar(64) NOT NULL DEFAULT '',
  `cast_list` varchar(500) NOT NULL DEFAULT '',
  `genre` varchar(100) NOT NULL DEFAULT '',
  `language` varchar(32) NOT NULL DEFAULT '国语',
  `region` varchar(32) NOT NULL DEFAULT '中国大陆',
  `duration_min` smallint NOT NULL,
  `release_date` date NOT NULL,
  `curator_score` decimal(3,1) NOT NULL DEFAULT '8.0',
  `accent_color` varchar(16) NOT NULL DEFAULT '#C08354',
  `moods` varchar(500) NOT NULL DEFAULT '',
  `curator_note` varchar(500) NOT NULL DEFAULT '',
  `poster_url` varchar(500) NOT NULL DEFAULT '',
  `status` varchar(16) NOT NULL DEFAULT 'NOW_SHOWING',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_movies_slug` (`slug`),
  KEY `idx_movies_status` (`status`,`id`),
  CONSTRAINT `ck_movies_duration` CHECK ((`duration_min` between 30 and 300)),
  CONSTRAINT `ck_movies_score` CHECK ((`curator_score` between 0 and 10)),
  CONSTRAINT `ck_movies_status` CHECK ((`status` in (_utf8mb4'NOW_SHOWING',_utf8mb4'COMING_SOON',_utf8mb4'ARCHIVED')))
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `order_seats`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_seats` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `order_id` bigint NOT NULL,
  `showtime_id` bigint NOT NULL,
  `seat_no` varchar(8) NOT NULL,
  `row_no` tinyint unsigned NOT NULL,
  `col_no` tinyint unsigned NOT NULL,
  `seat_type` varchar(16) NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_order_seats_no` (`order_id`,`seat_no`),
  KEY `idx_order_seats_showtime` (`showtime_id`),
  CONSTRAINT `fk_order_seats_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_order_seats_showtime` FOREIGN KEY (`showtime_id`) REFERENCES `showtimes` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `ck_order_seats_type` CHECK ((`seat_type` in (_utf8mb4'STANDARD',_utf8mb4'PRIME')))
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `order_no` varchar(32) NOT NULL,
  `user_id` bigint NOT NULL,
  `showtime_id` bigint NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'PENDING_PAYMENT',
  `seat_count` tinyint unsigned NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL DEFAULT '0.00',
  `discount_amount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `member_tier` varchar(16) NOT NULL DEFAULT 'STANDARD',
  `issued_at` datetime DEFAULT NULL,
  `stub_deleted_at` datetime DEFAULT NULL COMMENT '票根从用户票夹删除（软隐藏）时间；订单/票/钱包记录保留',
  `hold_expires_at` datetime NOT NULL,
  `paid_at` datetime DEFAULT NULL,
  `closed_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_orders_order_no` (`order_no`),
  KEY `idx_orders_user` (`user_id`,`created_at`),
  KEY `idx_orders_showtime` (`showtime_id`,`status`),
  KEY `idx_orders_expiry` (`status`,`hold_expires_at`),
  KEY `idx_orders_paid` (`paid_at`),
  KEY `idx_orders_created` (`created_at`),
  CONSTRAINT `fk_orders_showtime` FOREIGN KEY (`showtime_id`) REFERENCES `showtimes` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `fk_orders_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `ck_orders_member_tier` CHECK ((`member_tier` in (_utf8mb4'STANDARD',_utf8mb4'VIP',_utf8mb4'STUDENT'))),
  CONSTRAINT `ck_orders_seat_count` CHECK ((`seat_count` between 1 and 8)),
  CONSTRAINT `ck_orders_status` CHECK ((`status` in (_utf8mb4'PENDING_PAYMENT',_utf8mb4'PAID',_utf8mb4'CANCELLED',_utf8mb4'REFUNDED',_utf8mb4'EXPIRED'))),
  CONSTRAINT `ck_orders_total` CHECK ((`total_amount` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reviews` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `movie_id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  `rating` tinyint unsigned NOT NULL,
  `content` varchar(500) NOT NULL,
  `verified_purchase` tinyint(1) NOT NULL DEFAULT '0',
  `status` varchar(16) NOT NULL DEFAULT 'PUBLISHED',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_reviews_movie_user` (`movie_id`,`user_id`),
  KEY `idx_reviews_movie_status` (`movie_id`,`status`,`created_at`),
  KEY `idx_reviews_user` (`user_id`),
  CONSTRAINT `fk_reviews_movie` FOREIGN KEY (`movie_id`) REFERENCES `movies` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_reviews_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `ck_reviews_content` CHECK ((char_length(`content`) between 1 and 500)),
  CONSTRAINT `ck_reviews_rating` CHECK ((`rating` between 1 and 5)),
  CONSTRAINT `ck_reviews_status` CHECK ((`status` in (_utf8mb4'PUBLISHED',_utf8mb4'HIDDEN')))
) ENGINE=InnoDB AUTO_INCREMENT=89 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `showtime_seats`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `showtime_seats` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `showtime_id` bigint NOT NULL,
  `seat_no` varchar(8) NOT NULL,
  `row_no` tinyint unsigned NOT NULL,
  `col_no` tinyint unsigned NOT NULL,
  `seat_type` varchar(16) NOT NULL DEFAULT 'STANDARD',
  `price` decimal(10,2) NOT NULL,
  `status` varchar(16) NOT NULL DEFAULT 'AVAILABLE',
  `order_id` bigint DEFAULT NULL,
  `lock_expires_at` datetime DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_showtime_seats_no` (`showtime_id`,`seat_no`),
  KEY `idx_showtime_seats_status` (`showtime_id`,`status`),
  KEY `idx_showtime_seats_order` (`order_id`),
  KEY `idx_showtime_seats_expiry` (`status`,`lock_expires_at`),
  CONSTRAINT `fk_showtime_seats_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_showtime_seats_showtime` FOREIGN KEY (`showtime_id`) REFERENCES `showtimes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `ck_showtime_seats_price` CHECK ((`price` >= 0)),
  CONSTRAINT `ck_showtime_seats_status` CHECK ((`status` in (_utf8mb4'AVAILABLE',_utf8mb4'LOCKED',_utf8mb4'SOLD'))),
  CONSTRAINT `ck_showtime_seats_type` CHECK ((`seat_type` in (_utf8mb4'STANDARD',_utf8mb4'PRIME')))
) ENGINE=InnoDB AUTO_INCREMENT=14939 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `showtimes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `showtimes` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `movie_id` bigint NOT NULL,
  `cinema_id` bigint NOT NULL,
  `hall_id` bigint NOT NULL,
  `starts_at` datetime NOT NULL,
  `ends_at` datetime NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `format_label` varchar(80) NOT NULL DEFAULT '',
  `language_label` varchar(80) NOT NULL DEFAULT '',
  `status` varchar(16) NOT NULL DEFAULT 'ON_SALE',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_showtimes_starts` (`starts_at`,`status`),
  KEY `idx_showtimes_movie` (`movie_id`,`starts_at`),
  KEY `idx_showtimes_hall` (`hall_id`,`starts_at`),
  KEY `idx_showtimes_cinema` (`cinema_id`,`starts_at`),
  CONSTRAINT `fk_showtimes_cinema` FOREIGN KEY (`cinema_id`) REFERENCES `cinemas` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `fk_showtimes_hall` FOREIGN KEY (`hall_id`) REFERENCES `halls` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `fk_showtimes_movie` FOREIGN KEY (`movie_id`) REFERENCES `movies` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `ck_showtimes_price` CHECK (((`price` > 0) and (`price` <= 500))),
  CONSTRAINT `ck_showtimes_status` CHECK ((`status` in (_utf8mb4'ON_SALE',_utf8mb4'CANCELLED'))),
  CONSTRAINT `ck_showtimes_time` CHECK ((`ends_at` > `starts_at`))
) ENGINE=InnoDB AUTO_INCREMENT=164 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `tickets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tickets` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `ticket_no` varchar(32) NOT NULL,
  `order_id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  `showtime_id` bigint NOT NULL,
  `seat_no` varchar(8) NOT NULL,
  `status` varchar(16) NOT NULL DEFAULT 'VALID',
  `qr_payload` varchar(255) NOT NULL,
  `issued_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `used_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_tickets_ticket_no` (`ticket_no`),
  UNIQUE KEY `uk_tickets_order_seat` (`order_id`,`seat_no`),
  KEY `idx_tickets_user` (`user_id`,`status`),
  KEY `idx_tickets_showtime` (`showtime_id`),
  CONSTRAINT `fk_tickets_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_tickets_showtime` FOREIGN KEY (`showtime_id`) REFERENCES `showtimes` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `fk_tickets_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `ck_tickets_status` CHECK ((`status` in (_utf8mb4'VALID',_utf8mb4'USED',_utf8mb4'VOID')))
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `username` varchar(32) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `display_name` varchar(64) NOT NULL,
  `phone` varchar(32) DEFAULT NULL,
  `avatar_url` mediumtext,
  `member_tier` varchar(16) NOT NULL DEFAULT 'STANDARD',
  `member_expires_at` datetime DEFAULT NULL,
  `member_since` datetime DEFAULT NULL,
  `student_school` varchar(80) DEFAULT NULL,
  `student_no` varchar(32) DEFAULT NULL,
  `role` varchar(16) NOT NULL DEFAULT 'AUDIENCE',
  `balance` decimal(10,2) NOT NULL DEFAULT '0.00',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_users_username` (`username`),
  CONSTRAINT `ck_users_balance` CHECK ((`balance` >= 0)),
  CONSTRAINT `ck_users_member_tier` CHECK ((`member_tier` in (_utf8mb4'STANDARD',_utf8mb4'VIP',_utf8mb4'STUDENT'))),
  CONSTRAINT `ck_users_role` CHECK ((`role` in (_utf8mb4'AUDIENCE',_utf8mb4'ADMIN')))
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `wallet_transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wallet_transactions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `order_id` bigint DEFAULT NULL,
  `txn_type` varchar(20) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `balance_after` decimal(10,2) NOT NULL,
  `note` varchar(255) NOT NULL DEFAULT '',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_wallet_user` (`user_id`,`created_at`),
  KEY `idx_wallet_order` (`order_id`),
  CONSTRAINT `fk_wallet_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_wallet_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `ck_wallet_amount` CHECK ((`amount` <> 0)),
  CONSTRAINT `ck_wallet_balance` CHECK ((`balance_after` >= 0)),
  CONSTRAINT `ck_wallet_type` CHECK ((`txn_type` in (_utf8mb4'WELCOME_BONUS',_utf8mb4'PAYMENT',_utf8mb4'REFUND',_utf8mb4'MEMBERSHIP',_utf8mb4'TOPUP')))
) ENGINE=InnoDB AUTO_INCREMENT=55 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

