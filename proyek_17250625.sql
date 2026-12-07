-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Waktu pembuatan: 06 Des 2026 pada 13.19
-- Versi server: 8.0.30
-- Versi PHP: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Basis data: `proyek_17250625`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `dosen`
--

CREATE TABLE `dosen` (
  `id_dosen` int NOT NULL,
  `nidn` varchar(20) NOT NULL,
  `nama_dosen` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `program_studi` varchar(50) NOT NULL,
  `status_dosen` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `dosen`
--

INSERT INTO `dosen` (`id_dosen`, `nidn`, `nama_dosen`, `email`, `program_studi`, `status_dosen`) VALUES
(1, '0101018501', 'Dr. Ahmad Fauzi, M.Kom', 'ahmad.fauzi@kampus.ac.id', 'Informatika', 'aktif'),
(2, '0102028602', 'Dr. Siti Nurhaliza, M.T', 'siti.nurhaliza@kampus.ac.id', 'Informatika', 'aktif'),
(3, '0103038703', 'Budi Santoso, M.Kom', 'budi.santoso@kampus.ac.id', 'Informatika', 'aktif'),
(4, '0104048804', 'Dewi Lestari, M.Sc', 'dewi.lestari@kampus.ac.id', 'Sistem Informasi', 'aktif'),
(5, '0105058905', 'Eko Prasetyo, M.Kom', 'eko.prasetyo@kampus.ac.id', 'Sistem Informasi', 'aktif'),
(6, '0106069006', 'Fitri Handayani, M.T', 'fitri.handayani@kampus.ac.id', 'Informatika', 'aktif'),
(7, '0107079107', 'Gunawan Wijaya, M.Kom', 'gunawan.wijaya@kampus.ac.id', 'Teknik Komputer', 'aktif'),
(8, '0108089208', 'Hesti Purwanti, M.Sc', 'hesti.purwanti@kampus.ac.id', 'Sistem Informasi', 'aktif'),
(9, '0109099309', 'Ir. Bambang Sutrisno, M.T', 'bambang.sutrisno@kampus.ac.id', 'Teknik Komputer', 'nonaktif'),
(10, '0110109410', 'Joko Susilo, M.Kom', 'joko.susilo@kampus.ac.id', 'Informatika', 'aktif');

-- --------------------------------------------------------

--
-- Struktur dari tabel `kelas`
--

CREATE TABLE `kelas` (
  `id_kelas` int NOT NULL,
  `id_mata_kuliah` int NOT NULL,
  `id_dosen` int NOT NULL,
  `kode_kelas` varchar(10) NOT NULL,
  `hari` enum('senin','selasa','rabu','kamis','jumat','sabtu') NOT NULL,
  `jam_mulai` time NOT NULL,
  `jam_selesai` time NOT NULL,
  `ruang` varchar(20) NOT NULL,
  `kuota` int NOT NULL,
  `tahun_akademik` varchar(9) NOT NULL,
  `semester_aktif` enum('ganjil','genap') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `kelas`
--

INSERT INTO `kelas` (`id_kelas`, `id_mata_kuliah`, `id_dosen`, `kode_kelas`, `hari`, `jam_mulai`, `jam_selesai`, `ruang`, `kuota`, `tahun_akademik`, `semester_aktif`) VALUES
(1, 1, 1, 'IF101-A', 'senin', '08:00:00', '09:40:00', 'R101', 40, '2025/2026', 'ganjil'),
(2, 1, 6, 'IF101-B', 'selasa', '08:00:00', '09:40:00', 'R102', 40, '2025/2026', 'ganjil'),
(3, 2, 1, 'IF102-A', 'senin', '10:00:00', '11:40:00', 'R103', 35, '2025/2026', 'ganjil'),
(4, 3, 3, 'IF103-A', 'selasa', '10:00:00', '11:40:00', 'R201', 35, '2025/2026', 'ganjil'),
(5, 3, 10, 'IF103-B', 'rabu', '08:00:00', '09:40:00', 'R202', 35, '2025/2026', 'ganjil'),
(6, 4, 2, 'IF104-A', 'rabu', '10:00:00', '11:40:00', 'Lab1', 30, '2025/2026', 'ganjil'),
(7, 5, 4, 'SI201-A', 'kamis', '08:00:00', '09:40:00', 'R301', 30, '2025/2026', 'ganjil'),
(8, 6, 5, 'SI202-A', 'kamis', '10:00:00', '11:40:00', 'R302', 30, '2025/2026', 'ganjil'),
(9, 7, 7, 'TK301-A', 'jumat', '08:00:00', '09:40:00', 'Lab2', 30, '2025/2026', 'ganjil'),
(10, 8, 6, 'IF105-A', 'jumat', '10:00:00', '11:40:00', 'R104', 25, '2025/2026', 'ganjil'),
(11, 9, 8, 'SI203-A', 'sabtu', '08:00:00', '09:40:00', 'R303', 25, '2025/2026', 'ganjil'),
(12, 10, 7, 'TK302-A', 'sabtu', '10:00:00', '11:40:00', 'Lab3', 25, '2025/2026', 'ganjil');

-- --------------------------------------------------------

--
-- Struktur dari tabel `krs`
--

CREATE TABLE `krs` (
  `id_krs` int NOT NULL,
  `id_mahasiswa` int NOT NULL,
  `id_kelas` int NOT NULL,
  `tanggal_ambil` date NOT NULL,
  `status_krs` enum('menunggu','disetujui','ditolak','batal') NOT NULL DEFAULT 'menunggu'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `krs`
--

INSERT INTO `krs` (`id_krs`, `id_mahasiswa`, `id_kelas`, `tanggal_ambil`, `status_krs`) VALUES
(1, 1, 1, '2025-08-15', 'disetujui'),
(2, 1, 3, '2025-08-15', 'disetujui'),
(3, 1, 6, '2025-08-15', 'disetujui'),
(4, 2, 2, '2025-08-16', 'disetujui'),
(5, 2, 3, '2025-08-16', 'disetujui'),
(6, 3, 7, '2025-08-16', 'disetujui'),
(7, 3, 8, '2025-08-16', 'disetujui'),
(8, 4, 7, '2025-08-17', 'disetujui'),
(9, 4, 11, '2025-08-17', 'disetujui'),
(10, 5, 9, '2025-08-17', 'disetujui'),
(11, 5, 12, '2025-08-17', 'disetujui'),
(12, 6, 1, '2025-08-18', 'menunggu'),
(13, 6, 4, '2025-08-18', 'menunggu'),
(14, 7, 5, '2025-08-18', 'disetujui'),
(15, 7, 8, '2025-08-18', 'disetujui'),
(16, 8, 9, '2025-08-19', 'disetujui'),
(17, 8, 12, '2025-08-19', 'ditolak'),
(18, 9, 2, '2025-08-19', 'disetujui'),
(19, 9, 6, '2025-08-19', 'disetujui'),
(20, 10, 7, '2025-08-20', 'batal'),
(21, 11, 4, '2025-08-20', 'disetujui'),
(22, 11, 10, '2025-08-20', 'disetujui'),
(23, 12, 9, '2025-08-21', 'disetujui'),
(24, 12, 11, '2025-08-21', 'disetujui');

-- --------------------------------------------------------

--
-- Struktur dari tabel `mahasiswa`
--

CREATE TABLE `mahasiswa` (
  `id_mahasiswa` int NOT NULL,
  `nim` varchar(20) NOT NULL,
  `nama_mahasiswa` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `jenis_kelamin` enum('L','P') NOT NULL,
  `tanggal_lahir` date NOT NULL,
  `angkatan` int NOT NULL,
  `program_studi` varchar(50) NOT NULL,
  `status_mahasiswa` enum('aktif','cuti','lulus','nonaktif') NOT NULL DEFAULT 'aktif'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `mahasiswa`
--

INSERT INTO `mahasiswa` (`id_mahasiswa`, `nim`, `nama_mahasiswa`, `email`, `jenis_kelamin`, `tanggal_lahir`, `angkatan`, `program_studi`, `status_mahasiswa`) VALUES
(1, '2025001', 'Andi Pratama', 'andi.pratama@student.ac.id', 'L', '2005-03-12', 2025, 'Informatika', 'aktif'),
(2, '2025002', 'Bunga Citra', 'bunga.citra@student.ac.id', 'P', '2005-07-25', 2025, 'Informatika', 'aktif'),
(3, '2025003', 'Candra Wijaya', 'candra.wijaya@student.ac.id', 'L', '2004-11-02', 2025, 'Sistem Informasi', 'aktif'),
(4, '2025004', 'Dina Mariana', 'dina.mariana@student.ac.id', 'P', '2005-01-18', 2025, 'Sistem Informasi', 'aktif'),
(5, '2025005', 'Eka Saputra', 'eka.saputra@student.ac.id', 'L', '2005-05-30', 2025, 'Teknik Komputer', 'aktif'),
(6, '2025006', 'Fajar Nugroho', 'fajar.nugroho@student.ac.id', 'L', '2005-09-09', 2025, 'Informatika', 'aktif'),
(7, '2025007', 'Gita Puspita', 'gita.puspita@student.ac.id', 'P', '2005-12-14', 2025, 'Sistem Informasi', 'aktif'),
(8, '2025008', 'Hadi Kurniawan', 'hadi.kurniawan@student.ac.id', 'L', '2004-08-21', 2025, 'Teknik Komputer', 'aktif'),
(9, '2025009', 'Indah Sari', 'indah.sari@student.ac.id', 'P', '2005-02-27', 2025, 'Informatika', 'aktif'),
(10, '2025010', 'Joni Iskandar', 'joni.iskandar@student.ac.id', 'L', '2005-06-05', 2025, 'Sistem Informasi', 'cuti'),
(11, '2024011', 'Kartika Dewi', 'kartika.dewi@student.ac.id', 'P', '2004-04-16', 2024, 'Informatika', 'aktif'),
(12, '2024012', 'Lukman Hakim', 'lukman.hakim@student.ac.id', 'L', '2004-10-08', 2024, 'Teknik Komputer', 'aktif');

-- --------------------------------------------------------

--
-- Struktur dari tabel `mata_kuliah`
--

CREATE TABLE `mata_kuliah` (
  `id_mata_kuliah` int NOT NULL,
  `kode_mk` varchar(15) NOT NULL,
  `nama_mk` varchar(100) NOT NULL,
  `sks` int NOT NULL,
  `semester` int NOT NULL,
  `status_mk` enum('wajib','pilihan') NOT NULL DEFAULT 'wajib'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `mata_kuliah`
--

INSERT INTO `mata_kuliah` (`id_mata_kuliah`, `kode_mk`, `nama_mk`, `sks`, `semester`, `status_mk`) VALUES
(1, 'IF101', 'Pemrograman Dasar', 3, 1, 'wajib'),
(2, 'IF102', 'Struktur Data', 3, 3, 'wajib'),
(3, 'IF103', 'Basis Data', 3, 3, 'wajib'),
(4, 'IF104', 'Pemrograman Web', 3, 4, 'wajib'),
(5, 'SI201', 'Analisis Sistem', 3, 3, 'wajib'),
(6, 'SI202', 'Manajemen Proyek TI', 3, 5, 'wajib'),
(7, 'TK301', 'Jaringan Komputer', 3, 3, 'wajib'),
(8, 'IF105', 'Kecerdasan Buatan', 3, 5, 'pilihan'),
(9, 'SI203', 'Sistem Enterprise', 3, 5, 'pilihan'),
(10, 'TK302', 'Keamanan Sistem', 3, 6, 'pilihan');

-- --------------------------------------------------------

--
-- Struktur dari tabel `nilai`
--

CREATE TABLE `nilai` (
  `id_nilai` int NOT NULL,
  `id_krs` int NOT NULL,
  `nilai_angka` decimal(5,2) NOT NULL,
  `nilai_huruf` enum('A','A-','B+','B','B-','C+','C','D','E') NOT NULL,
  `bobot` decimal(3,2) NOT NULL
) ;

--
-- Dumping data untuk tabel `nilai`
--

INSERT INTO `nilai` (`id_nilai`, `id_krs`, `nilai_angka`, `nilai_huruf`, `bobot`) VALUES
(1, 1, 88.50, 'A-', 3.75),
(2, 2, 82.00, 'B+', 3.50),
(3, 3, 78.25, 'B', 3.00),
(4, 4, 91.00, 'A', 4.00),
(5, 5, 75.50, 'B', 3.00),
(6, 6, 85.75, 'A-', 3.75),
(7, 7, 69.00, 'C+', 2.50),
(8, 8, 80.00, 'B+', 3.50),
(9, 9, 88.00, 'A-', 3.75),
(10, 10, 72.50, 'B-', 2.75),
(11, 11, 90.00, 'A', 4.00),
(12, 14, 77.00, 'B', 3.00),
(13, 15, 84.50, 'B+', 3.50),
(14, 16, 68.75, 'C+', 2.50),
(15, 18, 93.00, 'A', 4.00);

-- --------------------------------------------------------

--
-- Struktur dari tabel `pembayaran`
--

CREATE TABLE `pembayaran` (
  `id_pembayaran` int NOT NULL,
  `id_mahasiswa` int NOT NULL,
  `tahun_akademik` varchar(9) NOT NULL,
  `semester_aktif` enum('ganjil','genap') NOT NULL,
  `jumlah_bayar` decimal(12,2) NOT NULL,
  `tanggal_bayar` date NOT NULL,
  `status_bayar` enum('lunas','cicil','belum') NOT NULL DEFAULT 'belum'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `pembayaran`
--

INSERT INTO `pembayaran` (`id_pembayaran`, `id_mahasiswa`, `tahun_akademik`, `semester_aktif`, `jumlah_bayar`, `tanggal_bayar`, `status_bayar`) VALUES
(1, 1, '2025/2026', 'ganjil', 3500000.00, '2025-08-10', 'lunas'),
(2, 2, '2025/2026', 'ganjil', 3500000.00, '2025-08-10', 'lunas'),
(3, 3, '2025/2026', 'ganjil', 3500000.00, '2025-08-11', 'lunas'),
(4, 4, '2025/2026', 'ganjil', 1750000.00, '2025-08-11', 'cicil'),
(5, 5, '2025/2026', 'ganjil', 4000000.00, '2025-08-12', 'lunas'),
(6, 6, '2025/2026', 'ganjil', 3500000.00, '2025-08-12', 'lunas'),
(7, 7, '2025/2026', 'ganjil', 1750000.00, '2025-08-13', 'cicil'),
(8, 8, '2025/2026', 'ganjil', 4000000.00, '2025-08-13', 'lunas'),
(9, 9, '2025/2026', 'ganjil', 3500000.00, '2025-08-14', 'lunas'),
(10, 10, '2025/2026', 'ganjil', 0.00, '2025-08-14', 'belum'),
(11, 11, '2025/2026', 'ganjil', 3500000.00, '2025-08-15', 'lunas'),
(12, 12, '2025/2026', 'ganjil', 4000000.00, '2025-08-15', 'lunas');

--
-- Indeks untuk tabel yang dibuang
--

--
-- Indeks untuk tabel `dosen`
--
ALTER TABLE `dosen`
  ADD PRIMARY KEY (`id_dosen`),
  ADD UNIQUE KEY `nidn` (`nidn`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indeks untuk tabel `kelas`
--
ALTER TABLE `kelas`
  ADD PRIMARY KEY (`id_kelas`),
  ADD UNIQUE KEY `uk_kelas` (`kode_kelas`,`tahun_akademik`,`semester_aktif`),
  ADD KEY `fk_kelas_mk` (`id_mata_kuliah`),
  ADD KEY `fk_kelas_dosen` (`id_dosen`);

--
-- Indeks untuk tabel `krs`
--
ALTER TABLE `krs`
  ADD PRIMARY KEY (`id_krs`),
  ADD UNIQUE KEY `uk_krs` (`id_mahasiswa`,`id_kelas`),
  ADD KEY `fk_krs_kelas` (`id_kelas`);

--
-- Indeks untuk tabel `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD PRIMARY KEY (`id_mahasiswa`),
  ADD UNIQUE KEY `nim` (`nim`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indeks untuk tabel `mata_kuliah`
--
ALTER TABLE `mata_kuliah`
  ADD PRIMARY KEY (`id_mata_kuliah`),
  ADD UNIQUE KEY `kode_mk` (`kode_mk`);

--
-- Indeks untuk tabel `nilai`
--
ALTER TABLE `nilai`
  ADD PRIMARY KEY (`id_nilai`),
  ADD UNIQUE KEY `id_krs` (`id_krs`);

--
-- Indeks untuk tabel `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD PRIMARY KEY (`id_pembayaran`),
  ADD KEY `fk_pembayaran_mahasiswa` (`id_mahasiswa`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `dosen`
--
ALTER TABLE `dosen`
  MODIFY `id_dosen` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT untuk tabel `kelas`
--
ALTER TABLE `kelas`
  MODIFY `id_kelas` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT untuk tabel `krs`
--
ALTER TABLE `krs`
  MODIFY `id_krs` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT untuk tabel `mahasiswa`
--
ALTER TABLE `mahasiswa`
  MODIFY `id_mahasiswa` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT untuk tabel `mata_kuliah`
--
ALTER TABLE `mata_kuliah`
  MODIFY `id_mata_kuliah` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT untuk tabel `nilai`
--
ALTER TABLE `nilai`
  MODIFY `id_nilai` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `pembayaran`
--
ALTER TABLE `pembayaran`
  MODIFY `id_pembayaran` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `kelas`
--
ALTER TABLE `kelas`
  ADD CONSTRAINT `fk_kelas_dosen` FOREIGN KEY (`id_dosen`) REFERENCES `dosen` (`id_dosen`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_kelas_mk` FOREIGN KEY (`id_mata_kuliah`) REFERENCES `mata_kuliah` (`id_mata_kuliah`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `krs`
--
ALTER TABLE `krs`
  ADD CONSTRAINT `fk_krs_kelas` FOREIGN KEY (`id_kelas`) REFERENCES `kelas` (`id_kelas`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_krs_mahasiswa` FOREIGN KEY (`id_mahasiswa`) REFERENCES `mahasiswa` (`id_mahasiswa`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `nilai`
--
ALTER TABLE `nilai`
  ADD CONSTRAINT `fk_nilai_krs` FOREIGN KEY (`id_krs`) REFERENCES `krs` (`id_krs`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD CONSTRAINT `fk_pembayaran_mahasiswa` FOREIGN KEY (`id_mahasiswa`) REFERENCES `mahasiswa` (`id_mahasiswa`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
