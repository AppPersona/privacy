-- AppPersona: structure of the users table (no user data)
-- Last synced with production: 2026-12-30

CREATE TABLE `users` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,

  -- Asked at registration
  `email_enc` varchar(512) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,   -- encrypted email
  `email_idx` char(64) CHARACTER SET ascii COLLATE ascii_bin DEFAULT NULL,   -- lookup value derived from email
  `email_mask` varchar(100) CHARACTER SET ascii COLLATE ascii_bin DEFAULT NULL, -- partly hidden email for display
  `password_hash` varchar(255) NOT NULL,                                     -- never the password itself
  `username` varchar(50) NOT NULL,                                           -- public

  -- Optional profile fields, added by the user later
  `name` varchar(100) DEFAULT NULL,
  `bio` varchar(160) DEFAULT NULL,
  `website` varchar(255) CHARACTER SET ascii COLLATE ascii_bin DEFAULT NULL,
  `github` varchar(39) CHARACTER SET ascii COLLATE ascii_bin DEFAULT NULL,
  `linkedin` varchar(100) CHARACTER SET ascii COLLATE ascii_bin DEFAULT NULL,
  `youtube` varchar(100) CHARACTER SET ascii COLLATE ascii_bin DEFAULT NULL,
  `x` varchar(15) CHARACTER SET ascii COLLATE ascii_bin DEFAULT NULL,
  `reddit` varchar(20) CHARACTER SET ascii COLLATE ascii_bin DEFAULT NULL,
  `instagram` varchar(30) CHARACTER SET ascii COLLATE ascii_bin DEFAULT NULL,

  -- Account state
  `email_verified_at` datetime DEFAULT NULL,
  `discoverable` tinyint(1) NOT NULL DEFAULT 0,                              -- lets search engines index the profile; off by default
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),

  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_users_username` (`username`),
  UNIQUE KEY `uq_users_email_idx` (`email_idx`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
