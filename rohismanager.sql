-- phpMyAdmin SQL Dump
-- version 4.8.4
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 09, 2025 at 03:45 PM
-- Server version: 10.1.37-MariaDB
-- PHP Version: 7.3.0

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `rohismanager`
--

-- --------------------------------------------------------

--
-- Table structure for table `app_logs`
--

CREATE TABLE `app_logs` (
  `log_id` int(11) NOT NULL,
  `Timestamp` varchar(255) DEFAULT NULL,
  `Action` varchar(255) DEFAULT NULL,
  `TableName` varchar(255) DEFAULT NULL,
  `RecordID` varchar(255) DEFAULT NULL,
  `SqlQuery` varchar(255) DEFAULT NULL,
  `UserID` varchar(255) DEFAULT NULL,
  `ServerIP` varchar(255) DEFAULT NULL,
  `RequestUrl` text,
  `RequestData` text,
  `RequestCompleted` varchar(255) DEFAULT NULL,
  `RequestMsg` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `barang`
--

CREATE TABLE `barang` (
  `id_barang` int(11) NOT NULL,
  `nama_barang` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `barang`
--

INSERT INTO `barang` (`id_barang`, `nama_barang`) VALUES
(1, 'Sapu'),
(2, 'Kipas'),
(3, 'Vacuum Cleaner'),
(4, 'Pel Lantai'),
(5, 'Ember'),
(6, 'Karpet Masjid'),
(7, 'Mimbar'),
(8, 'Mikrofon'),
(9, 'Speaker'),
(10, 'Lampu'),
(11, 'Al - Quran'),
(12, 'Jam Dinding'),
(13, 'Bedug');

-- --------------------------------------------------------

--
-- Table structure for table `dokumentasi`
--

CREATE TABLE `dokumentasi` (
  `id_dokumentasi` int(11) NOT NULL,
  `nama_kegiatan` varchar(11) NOT NULL,
  `foto` varchar(255) NOT NULL,
  `deskripsi_dokumen` text NOT NULL,
  `waktu_upload` datetime NOT NULL,
  `username` varchar(255) NOT NULL,
  `link` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `inventaris`
--

CREATE TABLE `inventaris` (
  `id_barang` int(11) NOT NULL,
  `username` varchar(255) DEFAULT NULL,
  `nama_barang` varchar(255) NOT NULL,
  `jumlah_barang` int(11) DEFAULT NULL,
  `status_barang` varchar(255) DEFAULT NULL,
  `tanggal_masuk` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `inventaris`
--

INSERT INTO `inventaris` (`id_barang`, `username`, `nama_barang`, `jumlah_barang`, `status_barang`, `tanggal_masuk`) VALUES
(34, 'Fajri', 'Sapu', 4, 'Baik', '2025-04-26 10:31:49'),
(35, 'Fajri', 'Kipas', 4, 'Rusak Ringan', '2025-04-26 10:32:02'),
(36, 'Fajri', 'Vacuum Cleaner', 0, 'Rusak Berat', '2025-04-26 10:32:16'),
(37, 'Fajri', 'Pel Lantai', 3, 'Baik', '2025-04-26 10:32:23');

-- --------------------------------------------------------

--
-- Table structure for table `jabatan`
--

CREATE TABLE `jabatan` (
  `id_jabatan` int(11) NOT NULL,
  `nama_jabatan` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `jabatan`
--

INSERT INTO `jabatan` (`id_jabatan`, `nama_jabatan`) VALUES
(1, 'Ketua Umum'),
(2, 'Ketua Keputrian'),
(3, 'Sekretaris'),
(4, 'Bendahara'),
(7, 'Anggota'),
(8, 'KPSDM'),
(9, 'DPK'),
(10, 'SYIAR'),
(11, 'DKM'),
(12, 'Sekretaris Jenderal');

-- --------------------------------------------------------

--
-- Table structure for table `kas`
--

CREATE TABLE `kas` (
  `id_kas` int(11) NOT NULL,
  `username` varchar(255) DEFAULT NULL,
  `jumlah_kas` varchar(255) NOT NULL,
  `jenis_kas` varchar(255) NOT NULL,
  `deskripsi` text NOT NULL,
  `tanggal` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `total_kas` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `kas`
--

INSERT INTO `kas` (`id_kas`, `username`, `jumlah_kas`, `jenis_kas`, `deskripsi`, `tanggal`, `total_kas`) VALUES
(21, 'admin', '5000', 'Pemasukan', '', '2025-04-26 07:03:08', 0),
(22, 'Fajri', '600000', 'Pemasukan', '', '2025-04-26 08:31:25', 0),
(23, 'Fajri', '4000000', 'Pemasukan', '', '2025-04-26 08:50:12', 0),
(24, 'Fajri', '305000', 'Pengeluaran', '', '2025-04-26 08:50:41', 0),
(25, 'Fajri', '6000', 'Pemasukan', '', '2025-09-09 12:58:55', 0),
(26, 'Fajri', '50000', 'Pemasukan', '', '2025-09-09 12:59:10', 0),
(27, 'Fajri', '7000', 'Pengeluaran', '', '2025-09-09 12:59:26', 0),
(28, 'Fajri', '50000', 'Pengeluaran', '', '2025-09-09 12:59:34', 0);

-- --------------------------------------------------------

--
-- Table structure for table `kegiatan`
--

CREATE TABLE `kegiatan` (
  `id_kegiatan` int(11) NOT NULL,
  `username` varchar(255) DEFAULT NULL,
  `nama_kegiatan` varchar(255) NOT NULL,
  `lokasi_kegiatan` varchar(255) NOT NULL,
  `deskripsi_kegiatan` text NOT NULL,
  `tanggal_kegiatan` datetime DEFAULT NULL,
  `kategori_kegiatan` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `kegiatan`
--

INSERT INTO `kegiatan` (`id_kegiatan`, `username`, `nama_kegiatan`, `lokasi_kegiatan`, `deskripsi_kegiatan`, `tanggal_kegiatan`, `kategori_kegiatan`) VALUES
(23, 'admin', 'Maulid', 'SMKN46 Jakarta', 'Kegiatan maulid di sekolah', '2025-04-18 06:50:29', 'Acara'),
(25, 'admin', 'Kajian Rutin Jumat', 'SMKN46 Jakarta', 'Kajian islami setelah sholat Jum&#39;at di masjid sekolah.', '2025-04-26 09:13:34', 'Kajian'),
(26, 'admin', 'Latihan Pidato Dakwah', 'SMKN46 Jakarta', '	Sesi latihan public speaking bertema dakwah untuk anggota Rohis.', '2025-04-26 09:15:00', 'Latihan'),
(27, 'admin', 'Bakti Sosial ke Panti Asuhan', 'SMKN 46 Jakarta', 'Kegiatan sosial berbagi ke panti asuhan di kota.', '2025-04-26 09:25:00', 'Bakti Sosial'),
(28, 'admin', 'Pesantren Kilat Ramadhan', 'SMKN46 Jakarta', 'Kegiatan intensif keislaman selama Ramadhan.', '2025-04-26 09:20:00', 'Acara');

-- --------------------------------------------------------

--
-- Table structure for table `pengumuman`
--

CREATE TABLE `pengumuman` (
  `id_pengumuman` int(11) NOT NULL,
  `nama_kegiatan` varchar(255) DEFAULT NULL,
  `username` varchar(255) DEFAULT NULL,
  `judul_pengumuman` varchar(255) NOT NULL,
  `isi_pengumuman` text NOT NULL,
  `tanggal_pengumuman` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `pengumuman`
--

INSERT INTO `pengumuman` (`id_pengumuman`, `nama_kegiatan`, `username`, `judul_pengumuman`, `isi_pengumuman`, `tanggal_pengumuman`) VALUES
(24, 'Kajian Rutin Jumat', 'admin', 'Jadwal Kajian Rutin Jumat', 'Assalamu&#39;alaikum, Kajian Rutin akan kembali diadakan setiap Jumat jam 13.00.', '2025-04-25 00:00:00'),
(26, 'Maulid', 'Fajri', ' Latihan Persiapan Maulid', 'Diharapkan seluruh siswa mengikuti latihan persiapan untuk acara Maulid yang akan diselenggarakan pada tanggal 25 Februari 2025. Kehadiran adalah wajib untuk semua anggota.', '2025-04-26 00:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `role_id` int(11) NOT NULL,
  `role` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`role_id`, `role`) VALUES
(1, 'Administrator'),
(3, 'Pengurus'),
(2, 'User');

-- --------------------------------------------------------

--
-- Table structure for table `role_permissions`
--

CREATE TABLE `role_permissions` (
  `permission_id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL,
  `page_name` varchar(255) NOT NULL,
  `action_name` varchar(255) NOT NULL,
  `id_jabatan` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `role_permissions`
--

INSERT INTO `role_permissions` (`permission_id`, `role_id`, `page_name`, `action_name`, `id_jabatan`) VALUES
(342, 0, 'absensi_kegiatan', 'list', 7),
(343, 0, 'absensi_kegiatan', 'view', 7),
(344, 0, 'absensi_kegiatan', 'add', 7),
(345, 0, 'absensi_kegiatan', 'edit', 7),
(346, 0, 'absensi_kegiatan', 'editfield', 7),
(347, 0, 'absensi_kegiatan', 'delete', 7),
(348, 0, 'absensi_kegiatan', 'import_data', 7),
(349, 0, 'app_logs', 'list', 7),
(350, 0, 'app_logs', 'view', 7),
(351, 0, 'app_logs', 'add', 7),
(352, 0, 'app_logs', 'edit', 7),
(353, 0, 'app_logs', 'editfield', 7),
(354, 0, 'app_logs', 'delete', 7),
(355, 0, 'app_logs', 'import_data', 7),
(356, 0, 'dokumentasi', 'list', 7),
(357, 0, 'dokumentasi', 'view', 7),
(358, 0, 'dokumentasi', 'add', 7),
(359, 0, 'dokumentasi', 'edit', 7),
(360, 0, 'dokumentasi', 'editfield', 7),
(361, 0, 'dokumentasi', 'delete', 7),
(362, 0, 'dokumentasi', 'import_data', 7),
(363, 0, 'inventaris', 'list', 7),
(364, 0, 'inventaris', 'view', 7),
(365, 0, 'inventaris', 'add', 7),
(366, 0, 'inventaris', 'edit', 7),
(367, 0, 'inventaris', 'editfield', 7),
(368, 0, 'inventaris', 'delete', 7),
(369, 0, 'inventaris', 'import_data', 7),
(370, 0, 'jabatan', 'list', 7),
(371, 0, 'jabatan', 'view', 7),
(372, 0, 'jabatan', 'add', 7),
(373, 0, 'jabatan', 'edit', 7),
(374, 0, 'jabatan', 'editfield', 7),
(375, 0, 'jabatan', 'delete', 7),
(376, 0, 'jabatan', 'import_data', 7),
(377, 0, 'kas', 'list', 7),
(378, 0, 'kas', 'view', 7),
(379, 0, 'kas', 'add', 7),
(380, 0, 'kas', 'edit', 7),
(381, 0, 'kas', 'editfield', 7),
(382, 0, 'kas', 'delete', 7),
(383, 0, 'kas', 'import_data', 7),
(384, 0, 'kegiatan', 'list', 7),
(385, 0, 'kegiatan', 'view', 7),
(386, 0, 'kegiatan', 'add', 7),
(387, 0, 'kegiatan', 'edit', 7),
(388, 0, 'kegiatan', 'editfield', 7),
(389, 0, 'kegiatan', 'delete', 7),
(390, 0, 'kegiatan', 'import_data', 7),
(391, 0, 'pengumuman', 'list', 7),
(392, 0, 'pengumuman', 'view', 7),
(393, 0, 'pengumuman', 'add', 7),
(394, 0, 'pengumuman', 'edit', 7),
(395, 0, 'pengumuman', 'editfield', 7),
(396, 0, 'pengumuman', 'delete', 7),
(397, 0, 'pengumuman', 'import_data', 7),
(398, 0, 'pengurus', 'list', 7),
(399, 0, 'pengurus', 'view', 7),
(400, 0, 'pengurus', 'add', 7),
(401, 0, 'pengurus', 'edit', 7),
(402, 0, 'pengurus', 'editfield', 7),
(403, 0, 'pengurus', 'delete', 7),
(404, 0, 'pengurus', 'import_data', 7),
(405, 0, 'role_permissions', 'list', 7),
(406, 0, 'role_permissions', 'view', 7),
(407, 0, 'role_permissions', 'add', 7),
(408, 0, 'role_permissions', 'edit', 7),
(409, 0, 'role_permissions', 'editfield', 7),
(410, 0, 'role_permissions', 'delete', 7),
(411, 0, 'role_permissions', 'import_data', 7),
(412, 0, 'roles', 'list', 7),
(413, 0, 'roles', 'view', 7),
(414, 0, 'roles', 'add', 7),
(415, 0, 'roles', 'edit', 7),
(416, 0, 'roles', 'editfield', 7),
(417, 0, 'roles', 'delete', 7),
(418, 0, 'roles', 'import_data', 7),
(419, 0, 'user', 'list', 7),
(420, 0, 'user', 'view', 7),
(421, 0, 'user', 'add', 7),
(422, 0, 'user', 'edit', 7),
(423, 0, 'user', 'editfield', 7),
(424, 0, 'user', 'delete', 7),
(425, 0, 'user', 'import_data', 7),
(426, 0, 'user', 'userregister', 7),
(427, 0, 'user', 'accountedit', 7),
(428, 0, 'user', 'accountview', 7),
(3972, 1, 'absensi_kegiatan', 'list', 0),
(3973, 1, 'absensi_kegiatan', 'view', 0),
(3974, 1, 'absensi_kegiatan', 'add', 0),
(3975, 1, 'absensi_kegiatan', 'edit', 0),
(3976, 1, 'absensi_kegiatan', 'editfield', 0),
(3977, 1, 'absensi_kegiatan', 'delete', 0),
(3978, 1, 'absensi_kegiatan', 'import_data', 0),
(3979, 1, 'app_logs', 'list', 0),
(3980, 1, 'dokumentasi', 'list', 0),
(3981, 1, 'dokumentasi', 'view', 0),
(3982, 1, 'dokumentasi', 'add', 0),
(3983, 1, 'dokumentasi', 'edit', 0),
(3984, 1, 'dokumentasi', 'editfield', 0),
(3985, 1, 'dokumentasi', 'delete', 0),
(3986, 1, 'dokumentasi', 'import_data', 0),
(3987, 1, 'inventaris', 'list', 0),
(3988, 1, 'inventaris', 'view', 0),
(3989, 1, 'inventaris', 'add', 0),
(3990, 1, 'inventaris', 'edit', 0),
(3991, 1, 'inventaris', 'editfield', 0),
(3992, 1, 'inventaris', 'delete', 0),
(3993, 1, 'inventaris', 'import_data', 0),
(3994, 1, 'jabatan', 'list', 0),
(3995, 1, 'jabatan', 'view', 0),
(3996, 1, 'jabatan', 'add', 0),
(3997, 1, 'jabatan', 'edit', 0),
(3998, 1, 'jabatan', 'editfield', 0),
(3999, 1, 'jabatan', 'delete', 0),
(4000, 1, 'jabatan', 'import_data', 0),
(4001, 1, 'kas', 'list', 0),
(4002, 1, 'kas', 'view', 0),
(4003, 1, 'kas', 'add', 0),
(4004, 1, 'kas', 'edit', 0),
(4005, 1, 'kas', 'editfield', 0),
(4006, 1, 'kas', 'delete', 0),
(4007, 1, 'kas', 'import_data', 0),
(4008, 1, 'kegiatan', 'list', 0),
(4009, 1, 'kegiatan', 'view', 0),
(4010, 1, 'kegiatan', 'add', 0),
(4011, 1, 'kegiatan', 'edit', 0),
(4012, 1, 'kegiatan', 'editfield', 0),
(4013, 1, 'kegiatan', 'delete', 0),
(4014, 1, 'kegiatan', 'import_data', 0),
(4015, 1, 'pengumuman', 'list', 0),
(4016, 1, 'pengumuman', 'view', 0),
(4017, 1, 'pengumuman', 'add', 0),
(4018, 1, 'pengumuman', 'edit', 0),
(4019, 1, 'pengumuman', 'editfield', 0),
(4020, 1, 'pengumuman', 'delete', 0),
(4021, 1, 'pengumuman', 'import_data', 0),
(4022, 1, 'pengurus', 'list', 0),
(4023, 1, 'pengurus', 'view', 0),
(4024, 1, 'pengurus', 'add', 0),
(4025, 1, 'pengurus', 'edit', 0),
(4026, 1, 'pengurus', 'editfield', 0),
(4027, 1, 'pengurus', 'delete', 0),
(4028, 1, 'pengurus', 'import_data', 0),
(4029, 1, 'roles', 'list', 0),
(4030, 1, 'user', 'list', 0),
(4031, 1, 'user', 'view', 0),
(4032, 1, 'user', 'add', 0),
(4033, 1, 'user', 'edit', 0),
(4034, 1, 'user', 'editfield', 0),
(4035, 1, 'user', 'delete', 0),
(4036, 1, 'user', 'import_data', 0),
(4037, 1, 'user', 'userregister', 0),
(4038, 1, 'user', 'accountedit', 0),
(4039, 1, 'user', 'accountview', 0),
(4040, 1, 'dokumentasi', 'list', 0),
(4041, 1, 'dokumentasi', 'view', 0),
(4042, 1, 'dokumentasi', 'add', 0),
(4043, 1, 'dokumentasi', 'edit', 0),
(4044, 1, 'dokumentasi', 'editfield', 0),
(4045, 1, 'dokumentasi', 'delete', 0),
(4046, 3, 'absensi_kegiatan', 'list', 0),
(4047, 3, 'absensi_kegiatan', 'view', 0),
(4048, 3, 'absensi_kegiatan', 'add', 0),
(4049, 3, 'absensi_kegiatan', 'edit', 0),
(4050, 3, 'absensi_kegiatan', 'editfield', 0),
(4051, 3, 'absensi_kegiatan', 'delete', 0),
(4052, 3, 'absensi_kegiatan', 'import_data', 0),
(4053, 3, 'dokumentasi', 'list', 0),
(4054, 3, 'dokumentasi', 'view', 0),
(4055, 3, 'dokumentasi', 'add', 0),
(4056, 3, 'dokumentasi', 'edit', 0),
(4057, 3, 'dokumentasi', 'editfield', 0),
(4058, 3, 'dokumentasi', 'delete', 0),
(4059, 3, 'dokumentasi', 'import_data', 0),
(4060, 3, 'inventaris', 'list', 0),
(4061, 3, 'inventaris', 'view', 0),
(4062, 3, 'inventaris', 'add', 0),
(4063, 3, 'inventaris', 'edit', 0),
(4064, 3, 'inventaris', 'editfield', 0),
(4065, 3, 'inventaris', 'delete', 0),
(4066, 3, 'inventaris', 'import_data', 0),
(4067, 3, 'jabatan', 'list', 0),
(4068, 3, 'jabatan', 'view', 0),
(4069, 3, 'jabatan', 'add', 0),
(4070, 3, 'jabatan', 'edit', 0),
(4071, 3, 'jabatan', 'editfield', 0),
(4072, 3, 'jabatan', 'delete', 0),
(4073, 3, 'jabatan', 'import_data', 0),
(4074, 3, 'kas', 'list', 0),
(4075, 3, 'kas', 'view', 0),
(4076, 3, 'kas', 'add', 0),
(4077, 3, 'kas', 'edit', 0),
(4078, 3, 'kas', 'editfield', 0),
(4079, 3, 'kas', 'delete', 0),
(4080, 3, 'kas', 'import_data', 0),
(4081, 3, 'kegiatan', 'list', 0),
(4082, 3, 'kegiatan', 'view', 0),
(4083, 3, 'kegiatan', 'add', 0),
(4084, 3, 'kegiatan', 'edit', 0),
(4085, 3, 'kegiatan', 'editfield', 0),
(4086, 3, 'kegiatan', 'delete', 0),
(4087, 3, 'kegiatan', 'import_data', 0),
(4088, 3, 'pengumuman', 'list', 0),
(4089, 3, 'pengumuman', 'view', 0),
(4090, 3, 'pengumuman', 'add', 0),
(4091, 3, 'pengumuman', 'edit', 0),
(4092, 3, 'pengumuman', 'editfield', 0),
(4093, 3, 'pengumuman', 'delete', 0),
(4094, 3, 'pengumuman', 'import_data', 0),
(4095, 3, 'pengurus', 'list', 0),
(4096, 3, 'pengurus', 'view', 0),
(4097, 3, 'user', 'list', 0),
(4098, 3, 'user', 'view', 0),
(4099, 3, 'user', 'accountview', 0),
(4100, 3, 'dokumentasi', 'list', 0),
(4101, 3, 'dokumentasi', 'view', 0),
(4102, 3, 'dokumentasi', 'add', 0),
(4103, 3, 'dokumentasi', 'edit', 0),
(4104, 3, 'dokumentasi', 'editfield', 0),
(4105, 3, 'dokumentasi', 'delete', 0),
(4106, 2, 'absensi_kegiatan', 'list', 0),
(4107, 2, 'absensi_kegiatan', 'view', 0),
(4108, 2, 'absensi_kegiatan', 'add', 0),
(4109, 2, 'dokumentasi', 'list', 0),
(4110, 2, 'dokumentasi', 'view', 0),
(4111, 2, 'inventaris', 'list', 0),
(4112, 2, 'inventaris', 'view', 0),
(4113, 2, 'kas', 'list', 0),
(4114, 2, 'kas', 'view', 0),
(4115, 2, 'kegiatan', 'list', 0),
(4116, 2, 'kegiatan', 'view', 0),
(4117, 2, 'pengumuman', 'list', 0),
(4118, 2, 'pengumuman', 'view', 0),
(4119, 2, 'pengurus', 'list', 0),
(4120, 2, 'pengurus', 'view', 0),
(4121, 2, 'user', 'list', 0),
(4122, 2, 'user', 'view', 0),
(4123, 2, 'user', 'accountedit', 0),
(4124, 2, 'user', 'accountview', 0),
(4125, 2, 'dokumentasi', 'list', 0),
(4126, 2, 'dokumentasi', 'view', 0);

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id_user` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) DEFAULT NULL,
  `photo` varchar(255) NOT NULL,
  `login_session_key` varchar(255) DEFAULT NULL,
  `email_status` varchar(255) DEFAULT NULL,
  `password_expire_date` datetime DEFAULT '2025-05-06 00:00:00',
  `password_reset_key` varchar(255) DEFAULT NULL,
  `role` varchar(255) DEFAULT 'User',
  `account_status` varchar(255) DEFAULT 'Active',
  `jabatan` varchar(255) NOT NULL DEFAULT 'Anggota'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id_user`, `username`, `email`, `password`, `photo`, `login_session_key`, `email_status`, `password_expire_date`, `password_reset_key`, `role`, `account_status`, `jabatan`) VALUES
(2, 'admin', 'katanawa58@gmail.com', '$2y$10$kx4ZbQcXboUP4ss1DvkfkO/PzM1Sp4bkrKyCvvHD/CcifRBedsUam', 'http://localhost/rohismanager/uploads/files/4jlfgzxvoq2d1mn.png', '4b4c610b20df3a22f4f5a93ee948df9b', NULL, '2025-09-10 14:23:55', '60cbbe0cb089fbd1312c4ee2448dcc60', 'Administrator', 'Active', 'Anggota'),
(16, 'Fajri', 'fajri12@gmail.com', '$2y$10$gg23AJA.NKL4bBoh4STQgO4I5NmuIudUlINPdPY9TCzmmfONNnnSy', 'http://localhost/rohismanager/uploads/files/1wldc3q2o9uzjxt.png', NULL, NULL, '2025-05-06 00:00:00', NULL, 'Pengurus', 'Active', 'DKM'),
(77, 'Anggota', 'anggota123@gmail.com', '$2y$10$HRNxMwj2nMzU.mCOV6K.zOyXnYnrq.I9bDU0GO0zwc9tC11tajkw2', '', NULL, NULL, '2025-05-06 00:00:00', NULL, 'User', 'Active', 'Anggota');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `app_logs`
--
ALTER TABLE `app_logs`
  ADD PRIMARY KEY (`log_id`);

--
-- Indexes for table `barang`
--
ALTER TABLE `barang`
  ADD PRIMARY KEY (`id_barang`);

--
-- Indexes for table `dokumentasi`
--
ALTER TABLE `dokumentasi`
  ADD PRIMARY KEY (`id_dokumentasi`);

--
-- Indexes for table `inventaris`
--
ALTER TABLE `inventaris`
  ADD PRIMARY KEY (`id_barang`);

--
-- Indexes for table `jabatan`
--
ALTER TABLE `jabatan`
  ADD PRIMARY KEY (`id_jabatan`);

--
-- Indexes for table `kas`
--
ALTER TABLE `kas`
  ADD PRIMARY KEY (`id_kas`);

--
-- Indexes for table `kegiatan`
--
ALTER TABLE `kegiatan`
  ADD PRIMARY KEY (`id_kegiatan`);

--
-- Indexes for table `pengumuman`
--
ALTER TABLE `pengumuman`
  ADD PRIMARY KEY (`id_pengumuman`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`role_id`),
  ADD UNIQUE KEY `role_name` (`role`);

--
-- Indexes for table `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD PRIMARY KEY (`permission_id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id_user`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `app_logs`
--
ALTER TABLE `app_logs`
  MODIFY `log_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1176;

--
-- AUTO_INCREMENT for table `barang`
--
ALTER TABLE `barang`
  MODIFY `id_barang` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `dokumentasi`
--
ALTER TABLE `dokumentasi`
  MODIFY `id_dokumentasi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- AUTO_INCREMENT for table `inventaris`
--
ALTER TABLE `inventaris`
  MODIFY `id_barang` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `jabatan`
--
ALTER TABLE `jabatan`
  MODIFY `id_jabatan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `kas`
--
ALTER TABLE `kas`
  MODIFY `id_kas` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `kegiatan`
--
ALTER TABLE `kegiatan`
  MODIFY `id_kegiatan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `pengumuman`
--
ALTER TABLE `pengumuman`
  MODIFY `id_pengumuman` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `role_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `role_permissions`
--
ALTER TABLE `role_permissions`
  MODIFY `permission_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4127;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=78;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
