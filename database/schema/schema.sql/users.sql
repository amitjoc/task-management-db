-- task_management.users definition

CREATE TABLE `users` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT 'user id and  user_id in foreign tables',
  `first_name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'users first name',
  `last_name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'last name of user',
  `email` text COLLATE utf8mb4_unicode_ci COMMENT 'email address of user',
  `created_at` datetime DEFAULT NULL COMMENT 'user created at  date and time in utc',
  `updated_at` datetime DEFAULT NULL COMMENT 'users details updated last time',
  `role` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'role of user basically admin,member,user',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='users basic details will be here';