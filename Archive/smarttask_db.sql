-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Aug 09, 2026 at 06:07 PM
-- Server version: 8.4.7
-- PHP Version: 8.3.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `smarttask_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
CREATE TABLE IF NOT EXISTS `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
CREATE TABLE IF NOT EXISTS `auth_group_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissions_group_id_b120cbf9` (`group_id`),
  KEY `auth_group_permissions_permission_id_84c5c92e` (`permission_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
CREATE TABLE IF NOT EXISTS `auth_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  KEY `auth_permission_content_type_id_2f476e4b` (`content_type_id`)
) ENGINE=MyISAM AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 3, 'add_permission'),
(6, 'Can change permission', 3, 'change_permission'),
(7, 'Can delete permission', 3, 'delete_permission'),
(8, 'Can view permission', 3, 'view_permission'),
(9, 'Can add group', 2, 'add_group'),
(10, 'Can change group', 2, 'change_group'),
(11, 'Can delete group', 2, 'delete_group'),
(12, 'Can view group', 2, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session'),
(25, 'Can add task', 7, 'add_task'),
(26, 'Can change task', 7, 'change_task'),
(27, 'Can delete task', 7, 'delete_task'),
(28, 'Can view task', 7, 'view_task');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user`
--

DROP TABLE IF EXISTS `auth_user`;
CREATE TABLE IF NOT EXISTS `auth_user` (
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
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `auth_user`
--

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
(1, 'pbkdf2_sha256$1200000$DMzGa30wrW2oofKieNY6zw$7qgdMlU6ZMbRrWJCXL8a+6Z/wB47daeNobDyvfHGnQ0=', '2026-07-16 18:36:34.403332', 0, 'LEE', '', '', '', 0, 1, '2026-07-15 15:17:48.692028');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--

DROP TABLE IF EXISTS `auth_user_groups`;
CREATE TABLE IF NOT EXISTS `auth_user_groups` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_user_id_6a12ed8b` (`user_id`),
  KEY `auth_user_groups_group_id_97559544` (`group_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--

DROP TABLE IF EXISTS `auth_user_user_permissions`;
CREATE TABLE IF NOT EXISTS `auth_user_user_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permissions_user_id_a95ead1b` (`user_id`),
  KEY `auth_user_user_permissions_permission_id_1fbb5f2c` (`permission_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
CREATE TABLE IF NOT EXISTS `django_admin_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext COLLATE utf8mb4_unicode_ci,
  `object_repr` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `action_flag` smallint UNSIGNED NOT NULL,
  `change_message` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6` (`user_id`)
) ;

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
CREATE TABLE IF NOT EXISTS `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=MyISAM AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(2, 'auth', 'group'),
(3, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(6, 'sessions', 'session'),
(7, 'ticktask', 'task');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
CREATE TABLE IF NOT EXISTS `django_migrations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `app` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2026-07-13 19:36:43.118044'),
(2, 'auth', '0001_initial', '2026-07-13 19:36:44.858451'),
(3, 'admin', '0001_initial', '2026-07-13 19:36:45.627264'),
(4, 'admin', '0002_logentry_remove_auto_add', '2026-07-13 19:36:45.660480'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2026-07-13 19:36:45.703560'),
(6, 'contenttypes', '0002_remove_content_type_name', '2026-07-13 19:36:45.902882'),
(7, 'auth', '0002_alter_permission_name_max_length', '2026-07-13 19:36:46.013567'),
(8, 'auth', '0003_alter_user_email_max_length', '2026-07-13 19:36:46.132565'),
(9, 'auth', '0004_alter_user_username_opts', '2026-07-13 19:36:46.153029'),
(10, 'auth', '0005_alter_user_last_login_null', '2026-07-13 19:36:46.259137'),
(11, 'auth', '0006_require_contenttypes_0002', '2026-07-13 19:36:46.266098'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2026-07-13 19:36:46.292505'),
(13, 'auth', '0008_alter_user_username_max_length', '2026-07-13 19:36:46.433291'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2026-07-13 19:36:46.636245'),
(15, 'auth', '0010_alter_group_name_max_length', '2026-07-13 19:36:46.735513'),
(16, 'auth', '0011_update_proxy_permissions', '2026-07-13 19:36:46.758153'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2026-07-13 19:36:46.856976'),
(18, 'sessions', '0001_initial', '2026-07-13 19:36:46.972642'),
(19, 'ticktask', '0001_initial', '2026-07-13 19:36:47.023252'),
(20, 'ticktask', '0002_task_owner', '2026-07-15 15:25:08.861142');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
CREATE TABLE IF NOT EXISTS `django_session` (
  `session_key` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `session_data` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('x3amu9zu6h3cs7omf57lkt24qg2ivkak', '.eJxVjDkOwjAQAP-yNbLiI15vSnreYK0vHECOFCcV4u8oUgpoZ0bzBs_7Vv3e8-rnBBNIuPyywPGZ2yHSg9t9EXFp2zoHcSTitF3clpRf17P9G1TuFSZwJSCyUSRlNnHUwZDjWErhnBFHVOx0sk6jUwMGQ5aTooiko3RmIAufL-XFN2g:1wk21O:S-xNeVabAH63QuVAbCpFlygZL925M0Zut0L7wQzdqZA', '2026-07-29 15:59:42.154073'),
('ux7vobdit5i94yo8lozr0oqaiohosxzq', '.eJxVjDkOwjAQAP-yNbLiI15vSnreYK0vHECOFCcV4u8oUgpoZ0bzBs_7Vv3e8-rnBBNIuPyywPGZ2yHSg9t9EXFp2zoHcSTitF3clpRf17P9G1TuFSZwJSCyUSRlNnHUwZDjWErhnBFHVOx0sk6jUwMGQ5aTooiko3RmIAufL-XFN2g:1wk1zH:UiiEjLu_nYdElmyZSTup_ZJ6TiXlWoCQaXscWMW-lP4', '2026-07-29 15:57:31.192394'),
('6dmz1rwstfklg2gbpt5ampzeec6rkr2x', '.eJxVjDkOwjAQAP-yNbLiI15vSnreYK0vHECOFCcV4u8oUgpoZ0bzBs_7Vv3e8-rnBBNIuPyywPGZ2yHSg9t9EXFp2zoHcSTitF3clpRf17P9G1TuFSZwJSCyUSRlNnHUwZDjWErhnBFHVOx0sk6jUwMGQ5aTooiko3RmIAufL-XFN2g:1wk21O:S-xNeVabAH63QuVAbCpFlygZL925M0Zut0L7wQzdqZA', '2026-07-29 15:59:42.611615'),
('24eki14x5orztw0ozf6e2dyd0csrrmy1', '.eJxVjDkOwjAQAP-yNbLiI15vSnreYK0vHECOFCcV4u8oUgpoZ0bzBs_7Vv3e8-rnBBNIuPyywPGZ2yHSg9t9EXFp2zoHcSTitF3clpRf17P9G1TuFSZwJSCyUSRlNnHUwZDjWErhnBFHVOx0sk6jUwMGQ5aTooiko3RmIAufL-XFN2g:1wk21O:S-xNeVabAH63QuVAbCpFlygZL925M0Zut0L7wQzdqZA', '2026-07-29 15:59:42.747699'),
('j2w531cclvxium8venq6h0kl6dm9fkcx', '.eJxVjDkOwjAQAP-yNbLiI15vSnreYK0vHECOFCcV4u8oUgpoZ0bzBs_7Vv3e8-rnBBNIuPyywPGZ2yHSg9t9EXFp2zoHcSTitF3clpRf17P9G1TuFSZwJSCyUSRlNnHUwZDjWErhnBFHVOx0sk6jUwMGQ5aTooiko3RmIAufL-XFN2g:1wkQwk:SlHv0bjhjekbS6nPBm8k7pGRqoRtaAdAneMaQMLbEUQ', '2026-07-30 18:36:34.405597');

-- --------------------------------------------------------

--
-- Table structure for table `ticktask_task`
--

DROP TABLE IF EXISTS `ticktask_task`;
CREATE TABLE IF NOT EXISTS `ticktask_task` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `completed` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `owner_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ticktask_task_owner_id_f586d899` (`owner_id`)
) ENGINE=MyISAM AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `ticktask_task`
--

INSERT INTO `ticktask_task` (`id`, `title`, `description`, `completed`, `created_at`, `owner_id`) VALUES
(11, 'hkhshjdbfn', 'mfndjshksc', 0, '2026-07-15 04:02:27.099128', NULL);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
