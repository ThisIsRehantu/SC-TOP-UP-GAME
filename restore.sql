-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Feb 25, 2025 at 01:46 AM
-- Server version: 10.6.20-MariaDB-cll-lve
-- PHP Version: 8.3.15

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `susepamz_submd`
--

-- --------------------------------------------------------

--
-- Table structure for table `beritas`
--

CREATE TABLE `beritas` (
  `id` bigint(20) NOT NULL,
  `path` varchar(255) NOT NULL,
  `tipe` varchar(255) NOT NULL,
  `deskripsi` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL, 
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `beritas`
--

INSERT INTO `beritas` (`id`, `path`, `tipe`, `deskripsi`, `created_at`, `updated_at`) VALUES
(16, '/assets/banner/e93f770e-f592-4cb3-af1f-9395c1aa3918.webp', 'banner', 'codeidn.com', '2024-02-08 19:41:42', '2024-02-08 19:41:42'),
(17, '/assets/banner/2eaa8478-226e-4137-a370-dc868e409ea5.webp', 'banner', 'codeidn.com', '2024-02-08 19:42:00', '2024-02-08 19:42:00');

-- --------------------------------------------------------

--
-- Table structure for table `data_joki`
--

CREATE TABLE `data_joki` (
  `id` bigint(20) NOT NULL,
  `order_id` text NOT NULL,
  `email_joki` text NOT NULL,
  `password_joki` text NOT NULL,
  `loginvia_joki` text NOT NULL,
  `nickname_joki` text NOT NULL,
  `request_joki` text NOT NULL,
  `catatan_joki` text NOT NULL,
  `jumlah_joki` text DEFAULT NULL,
  `status_joki` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL, 
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `deposits`
--

CREATE TABLE `deposits` (
  `id` bigint(20) NOT NULL,
  `username` varchar(255) NOT NULL,
  `metode` varchar(255) NOT NULL,
  `no_pembayaran` varchar(255) NOT NULL,
  `jumlah` bigint(20) NOT NULL,
  `status` enum('Success','Pending') NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL, 
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp(), 
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `flashsales`
--

CREATE TABLE `flashsales` (
  `id` bigint(20) NOT NULL,
  `kategori` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `layanan` varchar(225) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `gambar` varchar(225) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `nama` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `harga_promo` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `harga_normal` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL, 
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `gojeks`
--

CREATE TABLE `gojeks` (
  `id` int(11) NOT NULL,
  `auth_token` varchar(2000) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL, 
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `history__gojeks`
--

CREATE TABLE `history__gojeks` (
  `id` int(11) NOT NULL,
  `tanggal` varchar(255) NOT NULL,
  `keterangan` varchar(255) NOT NULL,
  `type` varchar(10) NOT NULL,
  `amount` varchar(10) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL, 
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `history__gojeks`
--

INSERT INTO `history__gojeks` (`id`, `tanggal`, `keterangan`, `type`, `amount`, `created_at`, `updated_at`) VALUES
(1, '2023-10-27 07:00:15.0', 'GO-PAY Transfer from Devi Pusvieta\n***********206\nðŸ’°', 'credit', '100000', '2023-11-10 22:06:31', '2023-11-10 22:06:31'),
(2, '2023-10-06 04:04:44.0', 'Penarikan Saldo Penghasilan Tokopedia', 'credit', '350000', '2023-11-10 22:06:31', '2023-11-10 22:06:31'),
(3, '2023-09-27 19:27:38.0', 'GO-PAY Transfer from Devi Pusvieta\n***********206\nðŸ’°', 'credit', '50000', '2023-11-10 22:06:31', '2023-11-10 22:06:31'),
(4, '2023-09-26 08:54:26.0', 'GO-PAY Transfer from Devi Pusvieta\n***********206\nðŸ’°', 'credit', '150000', '2023-11-10 22:06:31', '2023-11-10 22:06:31'),
(5, '2023-09-16 03:40:15.0', 'GO-PAY Transfer from Devi Pusvieta\n***********206\nðŸ’°', 'credit', '100000', '2023-11-10 22:06:31', '2023-11-10 22:06:31');

-- --------------------------------------------------------

--
-- Table structure for table `history__ovos`
--

CREATE TABLE `history__ovos` (
  `id` int(11) NOT NULL,
  `tanggal_transaksi` date NOT NULL,
  `jumlah_transaksi` varchar(255) NOT NULL,
  `tipe_transaksi` varchar(255) NOT NULL,
  `keterangan` varchar(255) NOT NULL, 
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `history__ovos`
--

INSERT INTO `history__ovos` (`id`, `tanggal_transaksi`, `jumlah_transaksi`, `tipe_transaksi`, `keterangan`) VALUES
(1, '2023-11-10', '8500', 'FINANCIAL SPLIT', 'Grab'),
(2, '2023-11-10', '51', 'LOYALTY EARNED POINTS', 'Grab'),
(3, '2023-11-10', '10000', 'TOPUP TRANSFER', 'Other Bank'),
(4, '2023-11-10', '10000', 'TOPUP TRANSFER FEE', 'OVO'),
(5, '2023-11-07', '18653', 'QRIS ISS PURCHASE', 'VIPAYMENT'),
(6, '2023-11-07', '11097', 'QRIS ISS PURCHASE', 'MedanPedia'),
(7, '2023-11-07', '30000', 'TOPUP CASH', 'Bank BRI'),
(8, '2023-11-07', '30000', 'TOPUP TRANSFER FEE', 'OVO'),
(9, '2023-11-06', '51', 'LOYALTY EARNED POINTS', 'Grab'),
(10, '2023-11-06', '8500', 'FINANCIAL SPLIT', 'Grab');

-- --------------------------------------------------------

--
-- Table structure for table `kategoris`
--

CREATE TABLE `kategoris` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(255) NOT NULL,
  `sub_nama` varchar(255) NOT NULL,
  `kode` varchar(255) DEFAULT NULL,
  `brand` varchar(255) DEFAULT NULL,
  `deskripsi_game` varchar(255) DEFAULT NULL,
  `server_id` tinyint(1) NOT NULL DEFAULT 0,
  `status` varchar(255) NOT NULL DEFAULT 'active',
  `deskripsi_field` varchar(255) DEFAULT NULL,
  `thumbnail` varchar(255) NOT NULL,
  `tipe` varchar(255) NOT NULL DEFAULT 'game',
  `petunjuk` varchar(255) DEFAULT NULL,
  `ket_layanan` varchar(3000) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `bannerlayanan` varchar(255) NOT NULL, 
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kategoris`
--

INSERT INTO `kategoris` (`id`, `nama`, `sub_nama`, `kode`, `brand`, `deskripsi_game`, `server_id`, `status`, `deskripsi_field`, `thumbnail`, `tipe`, `petunjuk`, `ket_layanan`, `created_at`, `updated_at`, `bannerlayanan`) VALUES
(22, 'Mobile Legends A', 'Moonton', 'mobile-legends-a', 'Mobile Legends A', NULL, 1, 'active', NULL, '/assets/thumbnail/cc355cc5-83f1-4691-aec1-b879f9c5c2a4.webp', 'game', '/assets/petunjuk/20230927_024912.png', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan Data Akun</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Masukkan Nomor WhatsApp</li>\r\n	<li>Klik Order Now & lakukan Pembayaran</li>\r\n</ol>', '2023-12-03 20:41:09', '2024-02-20 17:24:49', '/assets/bannerlayanan/cc355cc5-83f1-4691-aec1-b879f9c5c2a4.webp'),
(23, 'Mobile Legends', 'Moonton', 'mobile-legends', 'Mobile Legends', '', 1, 'active', '', '/assets/thumbnail/cc355cc5-83f1-4691-aec1-b879f9c5c2a4.webp', 'populer', '/assets/petunjuk/360_F_495286577_rpsT2Shmr6g81hOhGXALhxWOfx1vOQBa.jpg', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan ID (SERVER)</li>\r\n	<li>Pilih Nominal Diamond</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Masukkan Nomor WhatsApp yg benar!</li>\r\n	<li>Klik Beli & lakukan Pembayaran</li>\r\n	<li>Diamond akan masuk otomatis ke akun Anda.</li>\r\n</ol>', '2022-10-16 09:48:59', '2024-02-08 19:44:45', '/assets/bannerlayanan/360_F_495286577_rpsT2Shmr6g81hOhGXALhxWOfx1vOQBa.jpg'),
(24, 'Genshin Impact', 'HoYoverse', 'genshin-impact', 'Genshin Impact', '', 0, 'active', '', '/assets/thumbnail/Genshin Impact-6c4f (2).webp', 'populer', '/assets/petunjuk/genshin.png', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan ID dan SERVER</li>\r\n	<li>Pilih Nominal Genesis Crystal</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Masukkan Nomor WhatsApp yg benar!</li>\r\n	<li>Klik Beli & lakukan Pembayaran</li>\r\n	<li>Genesis Crystal akan masuk otomatis ke akun Anda.</li>\r\n</ol>', '2022-10-16 18:52:57', '2024-02-08 19:49:58', ''),
(29, 'Free Fire', 'Garena', 'free-fire', 'Free Fire', '', 0, 'active', '', '/assets/thumbnail/FF-6958.jpeg', 'populer', '/assets/petunjuk/ff-min-f79c.jpg', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan ID</li>\r\n	<li>Pilih Nominal Diamond</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Masukkan Nomor WhatsApp yg benar!</li>\r\n	<li>Klik Belo & lakukan Pembayaran</li>\r\n	<li>Diamond akan masuk otomatis ke akun Anda.</li>\r\n</ol>', '2022-10-17 18:35:18', '2024-02-08 19:49:17', '/assets/bannerlayanan/FF-6958.webp'),
(31, 'PUBG Mobile', 'Tencent Games', 'pubg-mobile', 'PUBG MOBILE', '-', 0, 'active', '<br>', '/assets/thumbnail/PUBG indo-ab6f (2).webp', 'populer', '/assets/petunjuk/pubg-min-7907.jpg', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan Data Akun</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Masukkan Nomor WhatsApp</li>\r\n	<li>Klik Order Now & lakukan Pembayaran</li>\r\n</ol>', '2022-10-17 18:39:48', '2024-02-17 14:45:49', '/assets/bannerlayanan/PUBG global-733b.webp'),
(54, 'Arena of Valor', 'Garena', 'aov', 'ARENA OF VALOR', '', 0, 'active', '', '/assets/thumbnail/AOV-6db2.webp', 'game', '/assets/petunjuk/aov.webp', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan Data Akun</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Masukkan Nomor WhatsApp</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n</ol>', '2022-10-30 05:52:12', '2023-12-07 04:27:38', ''),
(62, 'Indosat', 'indosat', 'Indosat', 'INDOSAT', '', 0, 'active', '', '/assets/thumbnail/indosat.png', 'pulsa', '/assets/petunjuk/Picsart_22-11-06_19-49-11-071.png', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan Data Akun</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Masukkan Nomor WhatsApp</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n</ol>\r\n\r\n<p>Pulsa Reguler open 24 jam, off 23:30-00:15 WIB</p>', '2022-11-06 13:33:51', '2023-12-07 04:32:47', ''),
(74, 'XL', 'xl', 'XL', 'XL', '', 0, 'active', '', '/assets/thumbnail/xl.png', 'pulsa', '/assets/petunjuk/Picsart_22-11-07_01-48-27-883.png', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan Data Akun</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Masukkan Nomor WhatsApp</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n</ol>\r\n\r\n<p>Pulsa Reguler open 24 jam, off 23:30-00:15 WIB</p>', '2022-11-06 18:48:58', '2023-12-07 04:33:01', ''),
(75, 'Three', 'three', 'Tri', 'THREE', '', 0, 'active', '', '/assets/thumbnail/tri.png', 'pulsa', '/assets/petunjuk/Picsart_22-11-07_01-50-10-897.png', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan Data Akun</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Masukkan Nomor WhatsApp</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n</ol>\r\n\r\n<p>Pulsa Reguler open 24 jam, off 23:30-00:15 WIB</p>', '2022-11-06 18:50:42', '2023-12-07 04:33:13', ''),
(76, 'Smartfren', 'smartfren', 'Smartfren', 'SMARTFREN', '', 0, 'active', '', '/assets/thumbnail/smartfren.jpg', 'pulsa', '/assets/petunjuk/Picsart_22-11-07_01-51-57-308.png', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan Data Akun</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Masukkan Nomor WhatsApp</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n</ol>\r\n\r\n<p>Pulsa Reguler open 24 jam, off 23:30-00:15 WIB</p>', '2022-11-06 18:52:18', '2023-12-07 04:33:41', ''),
(77, 'Telkomsel', 'Pulsa Reguler', 'Telkomsel', 'TELKOMSEL', '', 0, 'active', '', '/assets/thumbnail/telkomsel.png', 'pulsa', '/assets/petunjuk/Picsart_22-11-07_01-53-34-703.png', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan Data Akun</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Masukkan Nomor WhatsApp</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n</ol>\r\n\r\n<p>Pulsa Reguler open 24 jam, off 23:30-00:15 WIB</p>', '2022-11-06 18:54:01', '2023-12-07 04:33:58', ''),
(78, 'Axis', 'Pulsa Reguler', 'Axis', 'AXIS', '', 0, 'active', '', '/assets/thumbnail/axis.png', 'pulsa', '/assets/petunjuk/Picsart_22-11-07_01-55-33-797.png', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan Data Akun</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Masukkan Nomor WhatsApp</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n</ol>\r\n\r\n<p>Pulsa Reguler open 24 jam, off 23:30-00:15 WIB</p>', '2022-11-06 18:56:03', '2023-12-07 04:34:13', ''),
(8459, 'By U', 'Pulsa Reguler', 'by-u', 'by.U', '', 0, 'active', '', '/assets/thumbnail/byu.png', 'pulsa', '/assets/petunjuk/byu.png', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan Data Akun</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Masukkan Nomor WhatsApp</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n</ol>\r\n\r\n<p>Pulsa Reguler open 24 jam, off 23:30-00:15 WIB</p>', '2023-03-12 11:23:53', '2023-12-07 04:34:31', ''),
(8481, 'Youtube Premium', 'Youtube Premium', 'Youtube-Premium', 'youtube', NULL, 0, 'active', NULL, '/assets/thumbnail/alexander-shatov-niUkImZcSP8-unsplash.jpg', 'app', '/assets/petunjuk/youtube-premium-4096.png', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan Email Anda [contoh akupembeli@gmail.com]</li>\r\n	<li>Pilih Paket</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Tulis Nomor WhatsApp Sesuai Petunjuk</li>\r\n	<li>Klik Beli &amp; lakukan Pembayaran</li>\r\n</ol>\r\n\r\n<p><strong>Estimasi Antrian 1-6 Jam. Maximal 1x24 Jam</strong></p>\r\n\r\n<p>Layanan Aktif 09:00 - 19:00 WIB<br />\r\nMasukkan Email Anda<br />\r\nPilih Nominal<br />\r\nPilih Metode Pembayaran<br />\r\nTulis Nomor WhatsApp<br />\r\nKlik Beli &amp; lakukan Pembayaran<br />\r\nFull Garansi<br />\r\nAkun Youtube Di Kirim Melalui Whatsapp Bot.</p>', '2023-10-27 04:13:09', '2023-12-07 04:36:49', '/assets/bannerlayanan/youtube-premium-4096.png'),
(8482, 'Netflix Premium', 'Netflix Premium', 'Netflix-Premium', 'netflix', NULL, 0, 'active', NULL, '/assets/thumbnail/alexander-shatov-UVfvFrp4x4E-unsplash.jpg', 'app', '/assets/petunjuk/netflix.png', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Kolom 1 Masukkan Email Anda,Dan Kolom 2 Isi Dengan Request Profil Dan Pin 4 Digit</li>\r\n	<li>Pilih Nominal Paket</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Tulis Nomor WhatsApp Sesuai Petunjuk!</li>\r\n	<li>Klik Beli & lakukan Pembayaran</li>\r\n</ol>\r\n\r\n<p><span style=\"color:#000000\"><strong>Estimasi Antrian 1-6 Jam. Maximal 1x24 Jam</strong></span></p>', '2023-10-29 21:39:03', '2024-02-08 19:52:10', '/assets/bannerlayanan/netflix.png'),
(8483, 'Spotify Premium', 'Spotify Premium', 'Spotify-Premium', 'Spotify', NULL, 0, 'active', NULL, '/assets/thumbnail/alexander-shatov-w-qqwn5O-4I-unsplash.jpg', 'app', '/assets/petunjuk/spotify (2).jpg', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Kolom 1 Masukkan Email Anda,Dan Kolom 2 Isi Dengan Nama Lengkap Spotify</li>\r\n	<li>Pilih Nominal Paket</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Tulis Nomor WhatsApp Sesuai Petunjuk!</li>\r\n	<li>Klik Beli &amp; lakukan Pembayaran</li>\r\n</ol>', '2023-10-29 22:53:33', '2023-12-07 04:37:07', '/assets/bannerlayanan/spotify (2).jpg'),
(8484, 'Arena Breakout', 'Level Infinite', 'arena-breakout', 'Arena Breakout', NULL, 0, 'active', NULL, '/assets/thumbnail/1693994640_2b43ed9fc14a4b6296bf.jpg', 'game', '/assets/petunjuk/20230927_024912.png', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan Data Akun</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Masukkan Nomor WhatsApp</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n</ol>', '2023-11-09 01:17:35', '2023-12-07 04:27:54', '/assets/bannerlayanan/Arena Breakout Gamestore Indonesia-c1b2-original.webp'),
(8485, 'Undawn', 'Garena', 'undawn', 'Garena Undawn', NULL, 0, 'active', NULL, '/assets/thumbnail/undawn-577d-original.webp', 'populer', '/assets/petunjuk/20230927_024912.png', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan Data Akun</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Masukkan Nomor WhatsApp</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n</ol>\r\n\r\n<p>Proses 1 - 20 Menit</p>', '2023-11-09 01:23:11', '2023-12-07 04:26:12', '/assets/bannerlayanan/undawn-577d-original.webp'),
(8486, 'Canva Pro', 'Canva Pro', 'Canva Pro', 'Canva', NULL, 0, 'active', NULL, '/assets/thumbnail/cara-mendesain-logo-di-canva-1024x690.jpg', 'app', '/assets/petunjuk/cara-mendesain-logo-di-canva-1024x690.jpg', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan Data Akun</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Masukkan Nomor WhatsApp</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n</ol>', '2023-11-11 19:39:26', '2023-12-07 04:37:26', '/assets/bannerlayanan/cara-mendesain-logo-di-canva-1024x690.jpg'),
(8487, 'Disney Hotstar', 'Disney Hotstar', 'Disney-Hotstar', 'Disney', NULL, 0, 'active', NULL, '/assets/thumbnail/IMG_2355-5fdd-original.jpeg', 'app', '/assets/petunjuk/alexander-shatov-mr4JG4SYOF8-unsplash.jpg', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan Email Anda [contoh akupembeli@gmail.com]</li>\r\n	<li>Pilih Paket</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Tulis Nomor WhatsApp Sesuai Petunjuk</li>\r\n	<li>Klik Beli &amp; lakukan Pembayaran</li>\r\n</ol>\r\n\r\n<p><strong>Estimasi Antrian 1-6 Jam. Maximal 1x24 Jam</strong></p>', '2023-11-11 20:08:28', '2023-12-07 04:37:45', '/assets/bannerlayanan/alexander-shatov-mr4JG4SYOF8-unsplash.jpg'),
(8488, 'Amazon Prime Video', 'Amazon Prime Video', 'Amazon Prime Video', 'Prime Video', NULL, 0, 'active', NULL, '/assets/thumbnail/boliviainteligente-Z2A8hkOF8ak-unsplash.jpg', 'app', '/assets/petunjuk/boliviainteligente-Z2A8hkOF8ak-unsplash.jpg', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan Data Akun</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Masukkan Nomor WhatsApp</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n</ol>', '2023-11-11 20:14:12', '2023-12-07 04:38:00', '/assets/bannerlayanan/boliviainteligente-Z2A8hkOF8ak-unsplash.jpg'),
(8489, 'Joki Mobile Legends', 'Jasa Joki', 'Jasa-Joki', 'Joki Mobile Legends', NULL, 0, 'active', NULL, '/assets/thumbnail/joki.webp', 'joki', '/assets/petunjuk/youtube.png', '<p>Cara Order :</p>\r\n\r\n<p><strong>Joki Rank</strong>&nbsp;Mobile Legends dari&nbsp;<em>Fast TopUp</em>: Solusi Cepat Naik Rank !</p>\r\n\r\n<p>Kami mempersembahkan layanan joki Mobile Legends yang cepat, murah, serta aman dan terpercaya! Tingkatkan permainan dan rank Anda dengan bantuan dari profesional kami. Kami mengutamakan kepuasan dan keamanan akun Anda dalam setiap jasa yang kami berikan.</p>\r\n\r\n<p>Waktu Pengecekan Orderan :<br />\r\nOrderan yang sudah dibayarkan akan kami cek setiap hari mulai pukul 07.00 - 22.00 WIB.<br />\r\nUntuk orderan yang melewati batas waktu pengecekan, akan kami proses pada jam kerja di hari berikutnya.<br />\r\n<br />\r\nBerikut adalah langkah-langkah sederhana untuk Order Jasa Joki :</p>\r\n\r\n<p>Estimasi Waktu Proses :<br />\r\nKami berkomitmen untuk menyelesaikan jasa joki Anda dalam waktu 12-48 jam. Waktu penyelesaian dapat bervariasi tergantung pada jumlah dan kompleksitas pesanan. Kami berupaya untuk memberikan layanan secepat mungkin</p>\r\n\r\n<p><em>Fast TopUp</em>&nbsp;Sahabat Para Gamers!</p>\r\n\r\n<ol>\r\n	<li>\r\n	<ol>\r\n		<li>Lengkapi Data Akun Joki Dengan Teliti (Pastikan data yang Anda masukkan sudah benar dan lengkap)</li>\r\n		<li>Masukkan Jumlah Order Sesuai Tujuan Rank (Pastikan jumlah order sesuai dengan rank yang Anda inginkan dan sesuai dengan S&amp;K&nbsp;<em>Fast TopUp)</em></li>\r\n		<li>Pilih Metode Pembayaran (Kenyamanan Anda adalah prioritas kami. Kami menyediakan berbagai metode pembayaran yang mudah dan aman)</li>\r\n		<li>Masukkan Kode Promo Jika Ada (Gunakan kode promo untuk mendapatkan penawaran spesial dan diskon menarik)</li>\r\n		<li>Masukkan Nomor WhatsApp dan Email yang Valid (Dapatkan konfirmasi dan notifikasi langsung ke kontak Anda)</li>\r\n		<li>Klik Order Now &amp; Lakukan Pembayaran (Tunggu konfirmasi dari kami dan orderan Anda akan segera diproses)</li>\r\n	</ol>\r\n	</li>\r\n</ol>', '2023-11-14 18:39:26', '2023-12-07 04:31:48', '/assets/bannerlayanan/youtube.png'),
(8490, 'Metal Slug: Awakening', 'VNG', 'Metal Slug Awakening', 'Metal Slug Awakening', NULL, 0, 'active', NULL, '/assets/thumbnail/Metal Slug Awk Gamestore Indonesia-b785-original (2).webp', 'game', '/assets/petunjuk/20231115_051454.jpg', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan Data Akun</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Masukkan Nomor WhatsApp</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n</ol>', '2023-11-15 00:25:12', '2023-12-07 04:28:08', '/assets/bannerlayanan/20231115_051454.jpg'),
(8491, 'Ace Racer', 'NetEase', 'ace-racer', 'Ace Racer', NULL, 0, 'active', NULL, '/assets/thumbnail/Ace Racer Gamestore Indonesia-e68e-original.webp', 'game', '/assets/petunjuk/20230927_024912.png', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan Data Akun</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Masukkan Nomor WhatsApp</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n</ol>\r\n\r\n<p>Otomatis Speed Detikan</p>', '2023-11-17 00:01:40', '2023-12-07 04:28:23', '/assets/bannerlayanan/aceracer-55c2-original.jpg'),
(8492, 'Be The King: Judge Destiny', 'Chuang Cool Entertainment', 'Be-The-King', 'Be The King', NULL, 0, 'active', NULL, '/assets/thumbnail/Be The King-6b7a.webp', 'game', '/assets/petunjuk/20230927_024912.png', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan Data Akun</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Masukkan Nomor WhatsApp</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n</ol>\r\n\r\n<p>*Note : Proses maximal 1x24 jam apabila server gangguan/maintenance/restok (tidak berlaku produk promo dan vilog).</p>', '2023-11-17 00:09:07', '2023-12-07 04:28:40', '/assets/bannerlayanan/Be The King-6b7a.webp'),
(8493, 'Call of Duty Mobile', 'Garena', 'call-of-duty', 'Call of Duty Mobile', NULL, 0, 'active', NULL, '/assets/thumbnail/CODM-a478.webp', 'game', '/assets/petunjuk/20230927_024912.png', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan Data Akun</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Masukkan Nomor WhatsApp</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n</ol>', '2023-11-17 00:14:45', '2023-12-07 04:28:55', '/assets/bannerlayanan/CODM-a478.webp'),
(8494, 'Dragonheir', 'Dragonheir', 'Dragonheir', 'Dragonheir Silent Gods', NULL, 0, 'active', NULL, '/assets/thumbnail/Dragonheir gamestore indonesia-0b45-original.webp', 'game', '/assets/petunjuk/20230927_024912.png', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan Data Akun</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Masukkan Nomor WhatsApp</li>\r\n	<li>Klik Order Now & lakukan Pembayaran</li>\r\n</ol>', '2023-11-17 00:20:58', '2024-02-08 19:52:48', '/assets/bannerlayanan/Dragonheir gamestore indonesia-0b45-original.webp'),
(8495, 'Free Fire Max', 'Garena', 'freefire-max', 'Free Fire Max', NULL, 0, 'active', NULL, '/assets/thumbnail/ffmax.webp', 'populer', '/assets/petunjuk/20230927_024912.png', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan Data Akun</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Masukkan Nomor WhatsApp</li>\r\n	<li>Klik Order Now & lakukan Pembayaran</li>\r\n</ol>', '2023-11-19 05:51:26', '2024-02-08 19:53:15', '/assets/bannerlayanan/ffmax.webp'),
(8496, 'Eggy Party', 'Exptional Global', 'eggy-party', 'Eggy Party', NULL, 0, 'active', NULL, '/assets/thumbnail/eggyparty.webp', 'game', '/assets/petunjuk/Screenshot 2023-09-13 031805-f68f-original.png', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan Data Akun</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Masukkan Nomor WhatsApp</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n</ol>', '2023-11-19 05:53:50', '2023-12-07 04:29:08', '/assets/bannerlayanan/eggyparty.webp'),
(8497, 'Playstation PSN', 'Sony', 'Voucher-Playstation', 'Voucher PSN', NULL, 0, 'active', NULL, '/assets/thumbnail/playstation.webp', 'voucher', '/assets/petunjuk/20230927_024912.png', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan Nomor Whatsapp</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Tulis Nomor WhatsApp Sesuai Petunjuk</li>\r\n	<li>Klik Beli &amp; lakukan Pembayaran</li>\r\n</ol>\r\n\r\n<p><strong>Estimasi 1-6 Jam. Maximal 1x24 Jam ,Voucher Akan Dikirim Melalui Whatsapp</strong></p>', '2023-11-19 09:17:39', '2023-12-07 04:34:53', '/assets/bannerlayanan/playstation.webp'),
(8498, 'Steam Wallet', 'Valve', 'steam', 'Steam Wallet Code', NULL, 0, 'active', NULL, '/assets/thumbnail/steam.webp', 'voucher', '/assets/petunjuk/20230927_024912.png', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan Data Order</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Masukkan Nomor WhatsApp</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n</ol>', '2023-11-19 09:19:50', '2023-12-07 04:35:22', '/assets/bannerlayanan/steam.webp'),
(8499, 'Garena Shell', 'Garena', 'Voucher-Shell', 'Voucher Garena Shell', NULL, 0, 'active', NULL, '/assets/thumbnail/Garena Shell-8f10e.webp', 'voucher', '/assets/petunjuk/20230927_024912.png', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan Data Order</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Masukkan Nomor WhatsApp</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n</ol>', '2023-11-19 09:23:38', '2023-12-07 04:35:36', '/assets/bannerlayanan/Garena Shell-8f10e.webp'),
(8500, 'Voucher Razer Gold', 'Razer', 'Voucher-Razer', 'Voucher Razer Gold', NULL, 0, 'active', NULL, '/assets/thumbnail/razer.webp', 'voucher', '/assets/petunjuk/20230927_024912.png', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan Data Order</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Masukkan Nomor WhatsApp</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n</ol>', '2023-11-19 09:27:20', '2023-12-07 04:35:49', '/assets/bannerlayanan/razer.webp'),
(8501, 'Voucher Roblox', 'Roblox', 'Voucher-Roblox', 'Voucher Roblox', NULL, 0, 'active', NULL, '/assets/thumbnail/roblox.webp', 'voucher', '/assets/petunjuk/20230927_024912.png', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan Data Order</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Masukkan Nomor WhatsApp</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n</ol>', '2023-11-19 09:30:42', '2023-12-07 04:36:02', '/assets/bannerlayanan/roblox.webp'),
(8502, 'Voucher Valorant', 'Riot Games', 'Voucher-Valorant', 'Voucher Valorant', NULL, 0, 'active', NULL, '/assets/thumbnail/1657683755-icon-1656391130-icon-riot (1) (1)-428b-original.jpg', 'voucher', '/assets/petunjuk/1657683755-icon-1656391130-icon-riot (1) (1)-428b-original.jpg', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan Data Order</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Masukkan Nomor WhatsApp</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n</ol>', '2023-11-19 09:34:31', '2023-12-07 04:36:19', '/assets/bannerlayanan/1657683755-icon-1656391130-icon-riot (1) (1)-428b-original.jpg'),
(8503, 'Chimeraland', 'Level Infinite', 'Chimeraland', 'Chimeraland', NULL, 0, 'active', NULL, '/assets/thumbnail/1698377790_052ed53c7383b19a8a92.webp', 'game', '/assets/petunjuk/20230927_024912.png', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan Data Akun</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Masukkan Nomor WhatsApp</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n</ol>', '2023-11-22 15:24:19', '2023-12-07 04:29:22', '/assets/bannerlayanan/20230927_024912.png'),
(8504, 'Dragon Nest 2 Evolution', 'Level Infinite', 'Dragon Nest 2 Evolution', 'Dragon Nest 2 Evolution', NULL, 0, 'active', NULL, '/assets/thumbnail/dragon nest 2 gamestore indonesia-c49d-original.webp', 'game', '/assets/petunjuk/20230927_024912.png', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan Data Akun</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Masukkan Nomor WhatsApp</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n</ol>', '2023-11-22 15:34:25', '2023-12-07 04:29:38', '/assets/bannerlayanan/dragon-nest-2.webp'),
(8505, 'Dragon Raja', 'Zloong', 'Dragon Raja', 'Dragon Raja', NULL, 0, 'active', NULL, '/assets/thumbnail/Dragon Raja-d448.webp', 'game', '/assets/petunjuk/Halper_Dragon_Raja-3ff1.jpg', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan Data Akun</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Masukkan Nomor WhatsApp</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n</ol>', '2023-11-22 15:37:56', '2023-12-07 04:29:49', '/assets/bannerlayanan/Dragon Raja-d448.webp'),
(8506, 'Honkai Impact 3', 'Hoyoverse', 'Honkai Impact 3', 'Honkai Impact 3', NULL, 0, 'active', NULL, '/assets/thumbnail/honkai-a510b-original.webp', 'game', '/assets/petunjuk/honkai-impact_helper-23c8-original.png', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan Data Akun</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Masukkan Nomor WhatsApp</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n</ol>', '2023-11-22 15:41:45', '2023-12-07 04:30:10', '/assets/bannerlayanan/honkai-a510b-original.webp'),
(8507, 'Honkai Star Rail', 'Hoyoverse', 'honkai-star-rail', 'Honkai Star Rail', NULL, 0, 'active', NULL, '/assets/thumbnail/Honkai Star Rail.webp', 'game', '/assets/petunjuk/honkai-impact_helper-23c8-original.png', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan Data Akun</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Masukkan Nomor WhatsApp</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n</ol>', '2023-11-22 15:47:26', '2023-12-07 04:41:37', '/assets/bannerlayanan/Honkai Star Rail.webp'),
(8508, 'One Punch Man', 'FingerFun', 'One Punch Man', 'One Punch Man', NULL, 0, 'active', NULL, '/assets/thumbnail/one_punch_man-1c21-original.webp', 'game', '/assets/petunjuk/20230927_024912.png', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan Data Akun</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Masukkan Nomor WhatsApp</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n</ol>', '2023-11-22 16:01:28', '2023-12-07 04:30:33', '/assets/bannerlayanan/Halper_One_Pounc_Man-4b1c.jpg'),
(8509, 'Ragnarok M Eternal Love', 'Gravity', 'Ragnarok M Eternal Love', 'Ragnarok M Eternal Love', NULL, 0, 'active', NULL, '/assets/thumbnail/ragnarok m gamestore indonesia-5a4c-original.webp', 'game', '/assets/petunjuk/20230927_024912.png', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan Data Akun</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Masukkan Nomor WhatsApp</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n</ol>', '2023-11-22 16:02:47', '2023-12-07 04:30:47', '/assets/bannerlayanan/ragnarok m gamestore indonesia-5a4c-original.webp'),
(8510, 'Ragnarok Origin', 'Gravity Corporation', 'Ragnarok Origin', 'Ragnarok Origin', NULL, 0, 'active', NULL, '/assets/thumbnail/ragnarok_origin-5e28-original.webp', 'game', '/assets/petunjuk/Ragnarok Origin_Helper-3104e-original-Voca Game-104c5-original.jpeg', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan Data Akun</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Masukkan Nomor WhatsApp</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n</ol>', '2023-11-22 16:05:35', '2023-12-07 04:30:59', '/assets/bannerlayanan/ragnarok_origin-5e28-original.webp'),
(8511, 'Sausage Man', 'XD Global', 'Sausage Man', 'Sausage Man', NULL, 0, 'active', NULL, '/assets/thumbnail/Sausage Man-54d5.webp', 'game', '/assets/petunjuk/sman-min-a0f7.jpg', '<p>Cara Order :</p>\r\n\r\n<ol>\r\n	<li>Masukkan Data Akun</li>\r\n	<li>Pilih Nominal</li>\r\n	<li>Pilih Metode Pembayaran</li>\r\n	<li>Masukkan Nomor WhatsApp</li>\r\n	<li>Klik Order Now &amp; lakukan Pembayaran</li>\r\n</ol>', '2023-11-22 16:08:08', '2023-12-07 04:31:11', '/assets/bannerlayanan/Sausage Man-54d5.webp'),
(8514, 'DANA', 'DANA', 'DANA', 'DANA', NULL, 0, 'active', NULL, '/assets/thumbnail/Screenshot_20240119-065520.jpg', 'e-money', '/assets/petunjuk/Screenshot_20240119-065520.jpg', 'Deskripsi Layanan', '2024-01-18 23:56:21', '2024-02-19 08:05:50', '/assets/bannerlayanan/Screenshot_20240119-065520.jpg'),
(8515, 'GOPAY', 'GOPAY', 'GOPAY', 'GOPAY', NULL, 0, 'active', NULL, '/assets/thumbnail/Screenshot_20240119-094148.jpg', 'e-money', '/assets/petunjuk/Screenshot_20240119-094148.jpg', '-', '2024-01-19 02:42:16', '2024-01-19 02:42:16', '/assets/bannerlayanan/Screenshot_20240119-094148.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `layanans`
--

CREATE TABLE `layanans` (
  `id` bigint(20) NOT NULL,
  `kategori_id` varchar(255) NOT NULL,
  `layanan` varchar(255) NOT NULL,
  `provider_id` varchar(255) NOT NULL,
  `harga` bigint(20) NOT NULL,
  `harga_coret` int(11) DEFAULT NULL,
  `harga_member` bigint(20) NOT NULL,
  `harga_platinum` bigint(20) NOT NULL,
  `harga_gold` bigint(20) NOT NULL,
  `profit` text NOT NULL,
  `profit_member` text NOT NULL,
  `profit_platinum` text NOT NULL,
  `profit_gold` text NOT NULL,
  `catatan` longtext NOT NULL,
  `status` varchar(255) NOT NULL,
  `provider` varchar(255) NOT NULL,
  `product_logo` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `banner_flash_sale` text DEFAULT NULL,
  `harga_flash_salee` bigint(20) DEFAULT NULL,
  `is_flash_sale` tinyint(4) DEFAULT NULL,
  `judul_flash_sale` text DEFAULT NULL,
  `expired_flash_sale` date DEFAULT NULL, 
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `layanans`
--



-- --------------------------------------------------------

--
-- Table structure for table `methods`
--

CREATE TABLE `methods` (
  `id` bigint(20) NOT NULL,
  `name` varchar(55) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `images` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `code` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `keterangan` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `tipe` varchar(225) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL, 
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `methods`
--

INSERT INTO `methods` (`id`, `name`, `images`, `code`, `keterangan`, `tipe`, `created_at`, `updated_at`) VALUES
(1, 'CIMB Niaga VA', '/assets/thumbnail/cimbva (2).webp', 'CIMBVA', 'Dicek Otomatis', 'virtual-account', '2022-11-19 06:52:53', '2023-06-05 04:23:25'),
(2, 'BRI VA', '/assets/thumbnail/briva (2).webp', 'BRIVA', 'Dicek Otomatis', 'virtual-account', '2022-11-19 06:52:16', '2023-06-05 04:24:07'),
(3, 'MANDIRI VA', '/assets/thumbnail/mandiriva.webp', 'MANDIRIVA', 'Dicek Otomatis', 'virtual-account', '2022-11-19 06:51:46', '2023-06-05 04:24:30'),
(4, 'BCA VA', '/assets/thumbnail/bca (1).webp', 'BCAVA', 'Dicek Otomatis', 'virtual-account', '2022-11-19 06:50:24', '2023-06-05 04:25:17'),
(5, 'BNI VA', '/assets/thumbnail/bniva (1).webp', 'BNIVA', 'Dicek Otomatis', 'virtual-account', '2022-11-19 06:51:12', '2023-06-05 04:24:56'),
(6, 'OVO', '/assets/thumbnail/ovo (2).webp', 'OVO', 'Dicek Setiap 1 menit', 'e-walet', '2022-11-19 06:47:56', '2022-11-19 06:47:56'),
(7, 'QRIS (All Payment)', '/assets/thumbnail/qris.webp', 'QRIS2', 'Dicek Otomatis', 'qris', '2022-11-19 13:58:45', '2023-11-28 18:16:44'),
(8, 'GOPAY', '/assets/thumbnail/gopay (1).webp', 'GOPAY', 'Dicek Setiap 1 menit', 'e-walet', '2022-11-19 06:46:04', '2022-11-19 07:35:23'),
(9, 'PERMATA VA', '/assets/thumbnail/permatava (2).webp', 'PERMATAVA', 'Dicek Otomatis', 'virtual-account', '2022-11-19 06:55:22', '2023-06-05 10:16:21'),
(10, 'INDOMARET', '/assets/thumbnail/indomaret (1).webp', 'INDOMARET', 'Dicek Otomatis', 'convenience-store', '2022-11-19 06:56:00', '2022-11-19 06:56:00'),
(11, 'ALFAMART', '/assets/thumbnail/alfamart (1).webp', 'ALFAMART', 'Dicek Otomatis', 'convenience-store', '2022-11-19 06:56:33', '2022-11-19 06:56:33');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(11) NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL, 
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_resets_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2022_01_26_082220_create_kategoris_table', 1),
(6, '2022_01_26_102949_create_layanans_table', 1),
(7, '2022_01_29_111105_create_pembelians_table', 2),
(8, '2022_01_29_111703_create_pembayarans_table', 2),
(9, '2022_02_01_152716_create_ovos_table', 3),
(10, '2022_02_01_152824_create_history__ovos_table', 3),
(11, '2022_02_01_155618_create_gojeks_table', 4),
(12, '2022_02_01_155927_create_history__gojeks_table', 4),
(13, '2022_02_02_081840_create_methode_pembayarans_table', 5),
(14, '2022_02_02_084003_create_beritas_table', 6),
(15, '2022_04_08_133307_create_layanan_ppobs_table', 7),
(16, '2022_04_27_141044_create_deposits_table', 8);

-- --------------------------------------------------------

--
-- Table structure for table `ovos`
--

CREATE TABLE `ovos` (
  `id` bigint(20) NOT NULL,
  `RefId` varchar(255) NOT NULL,
  `UpdateAccessToken` varchar(1000) NOT NULL,
  `AuthToken` varchar(1000) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL, 
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pakets`
--

CREATE TABLE `pakets` (
  `id` bigint(20) NOT NULL,
  `nama` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL, 
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `pakets`
--

INSERT INTO `pakets` (`id`, `nama`, `created_at`, `updated_at`) VALUES
(3, 'Weekly Diamond', '2023-12-07 01:18:25', '2023-12-07 01:18:25'),
(4, 'Top Up Instant', '2023-12-07 01:18:34', '2024-02-17 13:49:15'),
(7, 'Special Item', '2023-12-07 01:26:56', '2023-12-07 01:26:56'),
(8, 'Pulsa Reguler', '2023-12-07 01:27:19', '2023-12-07 01:27:19');

-- --------------------------------------------------------

--
-- Table structure for table `paket_layanans`
--

CREATE TABLE `paket_layanans` (
  `id` bigint(20) NOT NULL,
  `paket_id` int(11) NOT NULL,
  `layanan_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL, 
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `paket_layanans`
--

INSERT INTO `paket_layanans` (`id`, `paket_id`, `layanan_id`, `created_at`, `updated_at`) VALUES
(26, 4, 251, '2023-12-07 03:59:20', '2023-12-07 03:59:20'),
(27, 4, 254, '2023-12-07 03:59:20', '2023-12-07 03:59:20'),
(28, 4, 252, '2023-12-07 03:59:20', '2023-12-07 03:59:20'),
(29, 4, 256, '2023-12-07 03:59:20', '2023-12-07 03:59:20'),
(30, 4, 3829, '2024-01-08 22:22:39', '2024-01-08 22:22:39'),
(31, 4, 3841, '2024-01-08 22:22:39', '2024-01-08 22:22:39'),
(32, 4, 3842, '2024-01-08 22:22:39', '2024-01-08 22:22:39'),
(33, 4, 6603, '2024-01-08 22:22:39', '2024-01-08 22:22:39'),
(34, 4, 6610, '2024-01-08 22:22:39', '2024-01-08 22:22:39'),
(35, 4, 3890, '2024-01-08 22:22:39', '2024-01-08 22:22:39'),
(36, 4, 3897, '2024-01-08 22:22:39', '2024-01-08 22:22:39'),
(37, 4, 3909, '2024-01-08 22:22:39', '2024-01-08 22:22:39'),
(38, 4, 3933, '2024-01-08 22:22:39', '2024-01-08 22:22:39'),
(39, 4, 6600, '2024-01-08 22:22:39', '2024-01-08 22:22:39'),
(40, 4, 3972, '2024-01-08 22:22:39', '2024-01-08 22:22:39'),
(41, 4, 3973, '2024-01-08 22:22:39', '2024-01-08 22:22:39'),
(42, 4, 3976, '2024-01-08 22:22:39', '2024-01-08 22:22:39'),
(43, 4, 3980, '2024-01-08 22:22:39', '2024-01-08 22:22:39'),
(44, 4, 6604, '2024-01-08 22:22:39', '2024-01-08 22:22:39'),
(45, 4, 6620, '2024-01-08 22:22:39', '2024-01-08 22:22:39'),
(46, 4, 4017, '2024-01-08 22:22:39', '2024-01-08 22:22:39'),
(47, 4, 4020, '2024-01-08 22:22:39', '2024-01-08 22:22:39'),
(48, 4, 4024, '2024-01-08 22:22:39', '2024-01-08 22:22:39'),
(49, 4, 4045, '2024-01-08 22:22:39', '2024-01-08 22:22:39'),
(50, 4, 4060, '2024-01-08 22:22:39', '2024-01-08 22:22:39'),
(51, 4, 6608, '2024-01-08 22:22:39', '2024-01-08 22:22:39'),
(52, 4, 4086, '2024-01-08 22:22:39', '2024-01-08 22:22:39'),
(53, 4, 6611, '2024-01-08 22:22:39', '2024-01-08 22:22:39'),
(54, 4, 6612, '2024-01-08 22:22:39', '2024-01-08 22:22:39'),
(55, 4, 6613, '2024-01-08 22:22:39', '2024-01-08 22:22:39'),
(56, 4, 4114, '2024-01-08 22:22:39', '2024-01-08 22:22:39'),
(57, 4, 4120, '2024-01-08 22:22:39', '2024-01-08 22:22:39'),
(58, 4, 6621, '2024-01-08 22:22:39', '2024-01-08 22:22:39'),
(59, 4, 4141, '2024-01-08 22:22:39', '2024-01-08 22:22:39'),
(60, 4, 4158, '2024-01-08 22:22:39', '2024-01-08 22:22:39'),
(61, 4, 4169, '2024-01-08 22:22:39', '2024-01-08 22:22:39'),
(62, 4, 4182, '2024-01-08 22:22:39', '2024-01-08 22:22:39'),
(63, 4, 4199, '2024-01-08 22:22:39', '2024-01-08 22:22:39'),
(64, 4, 4223, '2024-01-08 22:22:39', '2024-01-08 22:22:39'),
(65, 4, 6598, '2024-01-08 22:22:39', '2024-01-08 22:22:39'),
(66, 4, 4235, '2024-01-08 22:22:39', '2024-01-08 22:22:39'),
(67, 4, 6569, '2024-01-08 22:51:14', '2024-01-08 22:51:14'),
(68, 4, 6574, '2024-01-08 22:51:14', '2024-01-08 22:51:14'),
(69, 4, 6578, '2024-01-08 22:51:14', '2024-01-08 22:51:14'),
(70, 4, 6585, '2024-01-08 22:51:14', '2024-01-08 22:51:14'),
(71, 4, 6557, '2024-01-08 22:51:14', '2024-01-08 22:51:14'),
(72, 4, 6561, '2024-01-08 22:51:14', '2024-01-08 22:51:14'),
(73, 4, 6563, '2024-01-08 22:51:14', '2024-01-08 22:51:14'),
(74, 4, 6582, '2024-01-08 22:51:14', '2024-01-08 22:51:14'),
(75, 4, 6566, '2024-01-08 22:51:14', '2024-01-08 22:51:14'),
(76, 4, 6568, '2024-01-08 22:51:14', '2024-01-08 22:51:14'),
(77, 4, 6571, '2024-01-08 22:51:14', '2024-01-08 22:51:14'),
(78, 4, 6573, '2024-01-08 22:51:14', '2024-01-08 22:51:14'),
(79, 4, 6576, '2024-01-08 22:51:14', '2024-01-08 22:51:14'),
(80, 4, 6577, '2024-01-08 22:51:14', '2024-01-08 22:51:14'),
(81, 4, 6583, '2024-01-08 22:51:14', '2024-01-08 22:51:14'),
(82, 4, 6580, '2024-01-08 22:51:14', '2024-01-08 22:51:14'),
(83, 4, 6556, '2024-01-08 22:51:14', '2024-01-08 22:51:14'),
(84, 4, 6559, '2024-01-08 22:51:14', '2024-01-08 22:51:14'),
(85, 4, 6562, '2024-01-08 22:51:14', '2024-01-08 22:51:14'),
(86, 4, 6572, '2024-01-08 22:51:14', '2024-01-08 22:51:14'),
(87, 4, 6575, '2024-01-08 22:51:14', '2024-01-08 22:51:14'),
(89, 8, 6665, '2024-01-18 15:22:16', '2024-01-18 15:22:16'),
(90, 8, 6655, '2024-01-18 15:22:16', '2024-01-18 15:22:16'),
(91, 8, 6643, '2024-01-18 15:22:16', '2024-01-18 15:22:16'),
(92, 8, 6667, '2024-01-18 15:22:16', '2024-01-18 15:22:16'),
(93, 8, 6662, '2024-01-18 15:22:16', '2024-01-18 15:22:16'),
(94, 8, 6646, '2024-01-18 15:22:16', '2024-01-18 15:22:16'),
(95, 8, 6647, '2024-01-18 15:22:16', '2024-01-18 15:22:16'),
(96, 8, 6649, '2024-01-18 15:22:16', '2024-01-18 15:22:16'),
(97, 8, 6651, '2024-01-18 15:22:16', '2024-01-18 15:22:16'),
(98, 8, 6664, '2024-01-18 15:22:16', '2024-01-18 15:22:16'),
(99, 8, 6653, '2024-01-18 15:22:16', '2024-01-18 15:22:16'),
(100, 8, 6654, '2024-01-18 15:22:16', '2024-01-18 15:22:16'),
(101, 8, 6672, '2024-01-18 15:22:16', '2024-01-18 15:22:16'),
(102, 8, 6656, '2024-01-18 15:22:16', '2024-01-18 15:22:16'),
(103, 8, 6666, '2024-01-18 15:22:16', '2024-01-18 15:22:16'),
(104, 8, 6658, '2024-01-18 15:22:16', '2024-01-18 15:22:16'),
(105, 8, 6673, '2024-01-18 15:22:16', '2024-01-18 15:22:16'),
(106, 8, 6659, '2024-01-18 15:22:16', '2024-01-18 15:22:16'),
(107, 8, 6660, '2024-01-18 15:22:16', '2024-01-18 15:22:16'),
(108, 8, 6661, '2024-01-18 15:22:16', '2024-01-18 15:22:16'),
(109, 8, 6663, '2024-01-18 15:22:16', '2024-01-18 15:22:16'),
(110, 8, 6668, '2024-01-18 15:22:16', '2024-01-18 15:22:16'),
(111, 8, 6644, '2024-01-18 15:22:16', '2024-01-18 15:22:16'),
(112, 8, 6669, '2024-01-18 15:22:16', '2024-01-18 15:22:16'),
(113, 8, 6648, '2024-01-18 15:22:16', '2024-01-18 15:22:16'),
(114, 8, 6671, '2024-01-18 15:22:16', '2024-01-18 15:22:16'),
(115, 8, 6650, '2024-01-18 15:22:16', '2024-01-18 15:22:16'),
(116, 8, 6652, '2024-01-18 15:22:16', '2024-01-18 15:22:16'),
(117, 8, 6657, '2024-01-18 15:22:16', '2024-01-18 15:22:16'),
(118, 8, 6645, '2024-01-18 15:22:16', '2024-01-18 15:22:16'),
(119, 4, 6893, '2024-02-20 17:23:17', '2024-02-20 17:23:17'),
(120, 4, 6902, '2024-02-20 17:23:17', '2024-02-20 17:23:17'),
(121, 4, 6923, '2024-02-20 17:23:17', '2024-02-20 17:23:17'),
(122, 4, 6947, '2024-02-20 17:23:17', '2024-02-20 17:23:17'),
(123, 4, 6967, '2024-02-20 17:23:17', '2024-02-20 17:23:17'),
(124, 4, 7034, '2024-02-20 17:23:17', '2024-02-20 17:23:17'),
(125, 4, 7088, '2024-02-20 17:23:17', '2024-02-20 17:23:17'),
(126, 4, 7103, '2024-02-20 17:23:17', '2024-02-20 17:23:17'),
(127, 4, 7118, '2024-02-20 17:23:17', '2024-02-20 17:23:17'),
(128, 4, 7131, '2024-02-20 17:23:17', '2024-02-20 17:23:17'),
(129, 8, 10203, '2024-02-20 17:28:29', '2024-02-20 17:28:29'),
(130, 8, 10211, '2024-02-20 17:28:29', '2024-02-20 17:28:29'),
(131, 8, 10198, '2024-02-20 17:28:29', '2024-02-20 17:28:29'),
(132, 8, 10200, '2024-02-20 17:28:29', '2024-02-20 17:28:29'),
(133, 8, 10202, '2024-02-20 17:28:29', '2024-02-20 17:28:29'),
(134, 8, 10204, '2024-02-20 17:28:29', '2024-02-20 17:28:29'),
(135, 8, 10206, '2024-02-20 17:28:29', '2024-02-20 17:28:29'),
(136, 8, 10207, '2024-02-20 17:28:29', '2024-02-20 17:28:29');

-- --------------------------------------------------------

--
-- Table structure for table `pembayarans`
--

CREATE TABLE `pembayarans` (
  `id` bigint(20) NOT NULL,
  `order_id` varchar(255) NOT NULL,
  `username` varchar(255) DEFAULT NULL,
  `harga` varchar(255) NOT NULL,
  `no_pembayaran` varchar(255) NOT NULL,
  `no_pembeli` varchar(20) NOT NULL,
  `status` varchar(255) NOT NULL,
  `metode` varchar(255) NOT NULL,
  `metode_tipe` text DEFAULT NULL,
  `reference` varchar(255) NOT NULL,
  `type` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL, 
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `pembayarans`
--

INSERT INTO `pembayarans` (`id`, `order_id`, `username`, `harga`, `no_pembayaran`, `no_pembeli`, `status`, `metode`, `metode_tipe`, `reference`, `type`, `created_at`, `updated_at`) VALUES
(6, 'INV0055853NVD', NULL, '15180', '-', '6285225208583', 'Belum Lunas', 'GOPAY', NULL, '', NULL, '2024-02-20 17:30:55', '2024-02-20 17:30:55'),
(7, 'INV0553843NVD', NULL, '25626', '-', '62321', 'Belum Lunas', 'GOPAY', NULL, '', NULL, '2024-02-25 22:46:54', '2024-02-25 22:46:54');

-- --------------------------------------------------------

--
-- Table structure for table `pembelians`
--

CREATE TABLE `pembelians` (
  `id` bigint(20) NOT NULL,
  `order_id` varchar(255) NOT NULL,
  `username` varchar(255) DEFAULT NULL,
  `user_id` varchar(255) NOT NULL,
  `zone` varchar(255) DEFAULT NULL,
  `nickname` varchar(255) DEFAULT NULL,
  `layanan` varchar(255) NOT NULL,
  `harga` int(11) NOT NULL,
  `profit` int(11) NOT NULL,
  `provider_order_id` varchar(255) DEFAULT NULL,
  `keterangan` text DEFAULT NULL,
  `status` varchar(255) NOT NULL,
  `log` varchar(1000) DEFAULT NULL,
  `tipe_transaksi` varchar(255) NOT NULL DEFAULT 'game',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL, 
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pembelians`
--

INSERT INTO `pembelians` (`id`, `order_id`, `username`, `user_id`, `zone`, `nickname`, `layanan`, `harga`, `profit`, `provider_order_id`, `keterangan`, `status`, `log`, `tipe_transaksi`, `created_at`, `updated_at`) VALUES
(4, 'INV0055853NVD', 'codeidn', '085225208583', NULL, '085225208583', 'Telkomsel 15.000', 15180, 1518, NULL, 'Gagal Diproses.', 'Batal', '{\"data\":{\"ref_id\":\"\",\"customer_no\":\"085225208583\",\"buyer_sku_code\":\"TLKM15\",\"message\":\"Invalid Payload\",\"status\":\"Gagal\",\"rc\":\"40\",\"sn\":\"\"}}', 'game', '2024-02-20 17:30:55', '2024-03-24 07:30:25'),
(5, 'INV0553843NVD', NULL, '088880', NULL, '088880', 'Telkomsel 25.000', 25626, 2563, NULL, 'Gagal Diproses.', 'Batal', '{\"data\":{\"ref_id\":\"\",\"customer_no\":\"085225208583\",\"buyer_sku_code\":\"TLKM15\",\"message\":\"Invalid Payload\",\"status\":\"Gagal\",\"rc\":\"40\",\"sn\":\"\"}}', 'game', '2024-02-25 22:46:54', '2024-03-24 07:30:25');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL, 
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `promos`
--

CREATE TABLE `promos` (
  `id` bigint(20) NOT NULL,
  `nama` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `url` varchar(225) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `harga_normal` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `harga_promo` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `thumbnail` varchar(225) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL, 
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ratings`
--

CREATE TABLE `ratings` (
  `id` bigint(20) NOT NULL,
  `order_id` text NOT NULL,
  `kategori` text NOT NULL,
  `layanan` text NOT NULL,
  `no_pembeli` varchar(30) NOT NULL,
  `bintang` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `comment` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp(), 
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `setings`
--

CREATE TABLE `setings` (
  `id` int(11) NOT NULL,
  `web_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `web_keywords` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `web_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `ipaymu_va` varchar(225) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `ipaymu_key` varchar(225) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `digi_username` varchar(225) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `digi_apikey` varchar(225) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `bangjeff_apikey` varchar(225) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `apigames_secret` varchar(225) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `apigames_merchant` varchar(225) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `tripay_marchant_code` varchar(255) NOT NULL,
  `tripay_api` varchar(255) NOT NULL,
  `tripay_private_key` varchar(255) NOT NULL,
  `tokopay_merchantid` varchar(255) NOT NULL,
  `tokopay_secretkey` varchar(255) NOT NULL,
  `vip_apiid` varchar(225) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `vip_apikey` varchar(225) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `captcha_secret` varchar(225) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `captcha_sitekey` varchar(225) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `wa_key` varchar(225) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `wa_admin` varchar(225) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `ig_admin` varchar(225) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `tele_admin` varchar(225) NOT NULL,
  `line_admin` varchar(225) NOT NULL,
  `email_admin` varchar(225) NOT NULL,
  `tiktok_admin` varchar(225) NOT NULL,
  `yt_admin` varchar(225) NOT NULL,
  `ovo_admin` varchar(225) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `gopay_admin` varchar(225) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `shopeepay_admin` varchar(225) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `bca_admin` varchar(225) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `dana_admin` varchar(255) NOT NULL,
  `bri_admin` varchar(255) NOT NULL,
  `bsi_admin` varchar(255) NOT NULL,
  `web_logo` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `fav_ico` varchar(250) NOT NULL,
  `mystic_id` varchar(255) NOT NULL,
  `mystic_key` varchar(255) NOT NULL,
  `profit_public` text NOT NULL,
  `profit_member` text NOT NULL,
  `profit_platinum` text NOT NULL,
  `profit_gold` text NOT NULL,
  `harga_gold` text NOT NULL,
  `harga_platinum` text NOT NULL,
  `warna_1` varchar(255) NOT NULL,
  `warna_2` varchar(255) NOT NULL,
  `warna_3` varchar(255) NOT NULL,
  `warna_4` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL, 
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `setings`
--

INSERT INTO `setings` (`id`, `web_title`, `web_keywords`, `web_description`, `ipaymu_va`, `ipaymu_key`, `digi_username`, `digi_apikey`, `bangjeff_apikey`, `apigames_secret`, `apigames_merchant`, `tripay_marchant_code`, `tripay_api`, `tripay_private_key`, `tokopay_merchantid`, `tokopay_secretkey`, `vip_apiid`, `vip_apikey`, `captcha_secret`, `captcha_sitekey`, `wa_key`, `wa_admin`, `ig_admin`, `tele_admin`, `line_admin`, `email_admin`, `tiktok_admin`, `yt_admin`, `ovo_admin`, `gopay_admin`, `shopeepay_admin`, `bca_admin`, `dana_admin`, `bri_admin`, `bsi_admin`, `web_logo`, `fav_ico`, `mystic_id`, `mystic_key`, `profit_public`, `profit_member`, `profit_platinum`, `profit_gold`, `harga_gold`, `harga_platinum`, `warna_1`, `warna_2`, `warna_3`, `warna_4`, `created_at`, `updated_at`) VALUES
(1, 'Surga TopUp', 'Webiste Topup Game dan Entertaiment #1 Di Indonesia yang Tercepat,dan Terpercaya', 'Supplier top up game & voucher terlaris, murah, aman legal 100% buka 24 Jam dengan payment terlengkap Indonesia', '-', '-', 'waberooJE0ag', '0a47f128-c5a3-5b15-aace-0c3178d8d05c', '-', '-', '-', '-', '-', '-', '', '', '50oswhb2', 'CH9hU9YXI9g2B2xxxyjdeDuosRIVNuenxwEFHpC9gVoUChRce5QH8rwqeEQ3aVCF', '6LdKYuEqAAAAAC6-5YLKUbML6yVcebgtNfVx-G9f', '6LdKYuEqAAAAAMt7uKdRxCpQWgQeoDPzcf5AN-I4', 'eBZ7_yWKiG0P_NRxz8hh', 'https://wa.me/62', 'https://www.instagram.com/', 'https://t.me/', 'https://line.me/', 'cs@wcode.id', 'https://www.tiktok.com/', 'https://www.youtube.com/', '-', '-', '-', '-', '-', '-', '-', '/assets/thumbnail/logo.png', '/assets/thumbnail/logo.png', 'SqhwugFn', 'Pfej1kaIuCdOvSFmn486XttMgQKEjf0N9ZbNao1VkgGol4I7w4bVNyOmedsAETqO', '5', '4', '3', '2', '150000', '300000', '#0077ff', '#1c1d1e', '#34373b', '#c4c2c2', '2022-11-23 21:39:47', '2025-02-24 18:24:19');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) NOT NULL,
  `name` varchar(255) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `whatsapp` varchar(225) NOT NULL,
  `balance` bigint(20) NOT NULL,
  `role` enum('Admin','Member','Gold','Platinum') NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `otp` varchar(255) DEFAULT NULL, 
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `username`, `password`, `whatsapp`, `balance`, `role`, `created_at`, `updated_at`, `otp`) VALUES
(37, 'admin', 'admin', '$2y$10$GbRAKLlzK/wv6FgbV05PBOUr8Y69./qba8cTj7hz9M0oLtIoDE7la', '08123456789', 0, 'Admin', '2025-02-24 18:10:47', '2025-02-24 18:10:47', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `vouchers`
--

CREATE TABLE `vouchers` (
  `id` bigint(20) NOT NULL,
  `kode` varchar(255) NOT NULL,
  `promo` int(11) NOT NULL,
  `stock` int(11) NOT NULL,
  `max_potongan` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL, 
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `vouchers`
--

INSERT INTO `vouchers` (`id`, `kode`, `promo`, `stock`, `max_potongan`, `created_at`, `updated_at`) VALUES
(3, 'PROMO1', 10, 7, 10000, '2024-02-17 22:52:40', '2024-02-20 17:30:34');

--
-- Indexes for dumped tables
--


-- AUTO_INCREMENT for table `beritas`
--
ALTER TABLE `beritas`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `data_joki`
--
ALTER TABLE `data_joki`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `deposits`
--
ALTER TABLE `deposits`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `flashsales`
--
ALTER TABLE `flashsales`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `gojeks`
--
ALTER TABLE `gojeks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `history__gojeks`
--
ALTER TABLE `history__gojeks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `history__ovos`
--
ALTER TABLE `history__ovos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `kategoris`
--
ALTER TABLE `kategoris`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8516;

--
-- AUTO_INCREMENT for table `layanans`
--
ALTER TABLE `layanans`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10225;

--
-- AUTO_INCREMENT for table `methods`
--
ALTER TABLE `methods`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `ovos`
--
ALTER TABLE `ovos`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `pakets`
--
ALTER TABLE `pakets`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `paket_layanans`
--
ALTER TABLE `paket_layanans`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=137;

--
-- AUTO_INCREMENT for table `pembayarans`
--
ALTER TABLE `pembayarans`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `pembelians`
--
ALTER TABLE `pembelians`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `promos`
--
ALTER TABLE `promos`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `ratings`
--
ALTER TABLE `ratings`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `setings`
--
ALTER TABLE `setings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `vouchers`
--
ALTER TABLE `vouchers`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
