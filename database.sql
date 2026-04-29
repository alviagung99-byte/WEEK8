-- ============================================
-- SQL Setup untuk Modul 8 - CI3 CRUD
-- Database: ci3_project
-- ============================================

CREATE DATABASE IF NOT EXISTS ci3_project CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;

USE ci3_project;

CREATE TABLE IF NOT EXISTS `posts` (
    `id`         INT(11) NOT NULL AUTO_INCREMENT,
    `title`      VARCHAR(255) NOT NULL,
    `author`     VARCHAR(255) NOT NULL,
    `article`    TEXT NOT NULL,
    `image`      VARCHAR(255) DEFAULT NULL,
    `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Data contoh (opsional)
INSERT INTO `posts` (`title`, `author`, `article`, `image`, `created_at`, `updated_at`) VALUES
('Pengantar CodeIgniter 3', 'Admin', 'CodeIgniter 3 adalah framework PHP yang ringan dan mudah dipelajari. Framework ini menggunakan pola arsitektur MVC (Model-View-Controller) yang memisahkan logika bisnis, tampilan, dan pengelolaan data.', NULL, NOW(), NOW()),
('Mengenal MVC Architecture', 'Dosen', 'MVC adalah pola arsitektur yang membagi aplikasi menjadi tiga komponen utama: Model untuk mengelola data, View untuk menampilkan informasi, dan Controller sebagai penghubung keduanya.', NULL, NOW(), NOW());
