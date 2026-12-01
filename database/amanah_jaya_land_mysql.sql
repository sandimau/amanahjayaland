-- Amanah Jaya Land - MySQL/MariaDB import
-- Pilih database KOSONG di phpMyAdmin sebelum mengimpor berkas ini.
-- Jangan impor ke database yang sudah berisi data: CREATE TABLE akan gagal.
-- Data akun admin tidak disertakan; buat akun dengan php artisan admin:create setelah impor.
SET NAMES utf8mb4;

CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `menu_permissions` json DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `personal_access_tokens` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint unsigned NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`, `tokenable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `projects` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `summary` text DEFAULT NULL,
  `description` longtext DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `cover_image` varchar(255) DEFAULT NULL,
  `is_published` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `projects_slug_unique` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `gallery_images` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `project_id` bigint unsigned NOT NULL,
  `image_path` varchar(255) NOT NULL,
  `caption` varchar(255) DEFAULT NULL,
  `sort_order` int unsigned NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `gallery_images_project_id_foreign` (`project_id`),
  CONSTRAINT `gallery_images_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `contact_messages` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `site_contents` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `page` varchar(20) NOT NULL,
  `selector` varchar(1024) NOT NULL,
  `kind` varchar(20) NOT NULL,
  `node_index` smallint unsigned NOT NULL DEFAULT 0,
  `label` varchar(150) DEFAULT NULL,
  `value` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `site_contents_page_kind_index` (`page`, `kind`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `site_settings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `key` varchar(255) NOT NULL,
  `value` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `site_settings_key_unique` (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Data lokal diekspor dari database.sqlite di bawah ini.
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (1, CONVERT(0x323031345f31305f31325f3030303030305f6372656174655f75736572735f7461626c65 USING utf8mb4), 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (2, CONVERT(0x323031345f31305f31325f3130303030305f6372656174655f70617373776f72645f72657365745f746f6b656e735f7461626c65 USING utf8mb4), 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (3, CONVERT(0x323031395f30385f31395f3030303030305f6372656174655f6661696c65645f6a6f62735f7461626c65 USING utf8mb4), 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (4, CONVERT(0x323031395f31325f31345f3030303030315f6372656174655f706572736f6e616c5f6163636573735f746f6b656e735f7461626c65 USING utf8mb4), 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (5, CONVERT(0x323032365f31315f32365f3030303030315f6372656174655f70726f6a656374735f7461626c65 USING utf8mb4), 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (6, CONVERT(0x323032365f31315f32365f3030303030325f6372656174655f67616c6c6572795f696d616765735f7461626c65 USING utf8mb4), 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (7, CONVERT(0x323032365f31315f32365f3030303030335f6372656174655f636f6e746163745f6d657373616765735f7461626c65 USING utf8mb4), 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (8, CONVERT(0x323032365f31315f32365f3030303030345f6372656174655f736974655f636f6e74656e74735f7461626c65 USING utf8mb4), 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (9, CONVERT(0x323032365f31315f32365f3030303030355f6372656174655f736974655f73657474696e67735f7461626c65 USING utf8mb4), 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (10, CONVERT(0x323032365f31315f32365f3030303030365f6164645f7065726d697373696f6e735f746f5f75736572735f7461626c65 USING utf8mb4), 2);
INSERT INTO `projects` (`id`, `name`, `slug`, `summary`, `description`, `location`, `cover_image`, `is_published`, `created_at`, `updated_at`) VALUES (1, CONVERT(0x6b61776173616e2068696a6175 USING utf8mb4), CONVERT(0x6b61776173616e2d68696a6175 USING utf8mb4), CONVERT(0x7465737465 USING utf8mb4), CONVERT(0x736574736574 USING utf8mb4), CONVERT(0x62616e64756e67 USING utf8mb4), CONVERT(0x70726f6a656374732f5956495155705a5a6d7873786453676b347437507365475766466b703044387464526237744c46432e6a7067 USING utf8mb4), 1, CONVERT(0x323032362d31312d32362030363a35333a3031 USING utf8mb4), CONVERT(0x323032362d31312d32362030363a35333a3139 USING utf8mb4));
INSERT INTO `projects` (`id`, `name`, `slug`, `summary`, `description`, `location`, `cover_image`, `is_published`, `created_at`, `updated_at`) VALUES (2, CONVERT(0x527562792046756c746f6e USING utf8mb4), CONVERT(0x727562792d66756c746f6e USING utf8mb4), CONVERT(0x53757363697069742065737420616420646f6c6f722061206573742063696c6c756d20646f6c6f72656d20766f6c7570746174656d20636f6e7365717561747572206573736520736564206573742071756964656d20617373756d656e6461206f66666963696973206d6f6c6c69746961206e6f6e20656e696d USING utf8mb4), CONVERT(0x5365642073756e7420766f6c7570746174656d USING utf8mb4), CONVERT(0x4f64696f206578206c61626f726520666163696c69732074656d706f7220646f6c6f722069746171756520617574206c61626f72756d2071756961206f636361656361742064656c6563747573206572726f722070726f766964656e7420616420646f6c6f72656d USING utf8mb4), CONVERT(0x70726f6a656374732f597370436a4a747843563564686f767a4336734b447041364532416a52394c56754f7151433759582e6a7067 USING utf8mb4), 1, CONVERT(0x323032362d31312d32362030363a35353a3031 USING utf8mb4), CONVERT(0x323032362d31312d32362030363a35353a3031 USING utf8mb4));
INSERT INTO `gallery_images` (`id`, `project_id`, `image_path`, `caption`, `sort_order`, `created_at`, `updated_at`) VALUES (1, 1, CONVERT(0x67616c6c6572792f326b59556b5342776266446936685763634763454e6f6d5635454334686e32574e746a34387941312e6a7067 USING utf8mb4), NULL, 0, CONVERT(0x323032362d31312d32362030363a35343a3234 USING utf8mb4), CONVERT(0x323032362d31312d32362030363a35343a3234 USING utf8mb4));
INSERT INTO `gallery_images` (`id`, `project_id`, `image_path`, `caption`, `sort_order`, `created_at`, `updated_at`) VALUES (2, 2, CONVERT(0x67616c6c6572792f3653474f6e623441526d66736d434f76714662794c526451676133796834664c64725652445779522e6a7067 USING utf8mb4), NULL, 0, CONVERT(0x323032362d31312d32362030363a35353a3035 USING utf8mb4), CONVERT(0x323032362d31312d32362030363a35353a3035 USING utf8mb4));
INSERT INTO `site_contents` (`id`, `page`, `selector`, `kind`, `node_index`, `label`, `value`, `created_at`, `updated_at`) VALUES (1, CONVERT(0x676c6f62616c USING utf8mb4), CONVERT(0x2e616a6c2d666f6f746572203e206469763a6e74682d6f662d74797065283129203e206469763a6e74682d6f662d74797065283129203e206469763a6e74682d6f662d74797065283129203e20613a6e74682d6f662d74797065283429 USING utf8mb4), CONVERT(0x6c696e6b USING utf8mb4), 0, CONVERT(0x41 USING utf8mb4), CONVERT(0x68747470733a2f2f6578616d706c652e636f6d2f616d616e61682d6a6179612d6c616e642f66616365626f6f6b74657374 USING utf8mb4), CONVERT(0x323032362d31312d32362030363a32363a3530 USING utf8mb4), CONVERT(0x323032362d31312d32362030363a32363a3530 USING utf8mb4));
