-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Nov 15, 2025 at 08:43 AM
-- Server version: 8.0.30
-- PHP Version: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `sistem-kasir-praukk`
--

-- --------------------------------------------------------

--
-- Table structure for table `tb_detail_penjualan`
--

CREATE TABLE `tb_detail_penjualan` (
  `DetailId` int NOT NULL,
  `PenjualanId` varchar(11) NOT NULL,
  `ProdukId` int NOT NULL,
  `JumlahProduk` int NOT NULL,
  `SubTotal` decimal(10,0) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tb_detail_penjualan`
--

INSERT INTO `tb_detail_penjualan` (`DetailId`, `PenjualanId`, `ProdukId`, `JumlahProduk`, `SubTotal`) VALUES
(36, '2510250001', 3, 5, 25000),
(37, '2510250001', 2, 5, 50000),
(38, '2510260002', 3, 10, 50000),
(40, '2510260003', 3, 10, 50000),
(41, '2510260002', 2, 2, 20000),
(42, '2510290004', 2, 2, 20000);

-- --------------------------------------------------------

--
-- Table structure for table `tb_pelanggan`
--

CREATE TABLE `tb_pelanggan` (
  `PelangganId` int NOT NULL,
  `NamaPelanggan` varchar(225) NOT NULL,
  `Alamat` text NOT NULL,
  `NomerTelephone` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tb_pelanggan`
--

INSERT INTO `tb_pelanggan` (`PelangganId`, `NamaPelanggan`, `Alamat`, `NomerTelephone`) VALUES
(2, 'Jajang Rendang Tancak Malek', 'Jl. Nangka, Wonowaru, Wonosewu, Jakarta', '081000000000'),
(3, 'Hendra ', 'Jl. Nangka, Wonowaru, Wonosewu, Jakarta', '082453875999'),
(4, 'Richael Angelina', 'Jl. Nangka, Wonowaru, Wonosewu, Jakarta', '082453875999'),
(5, 'Wira Anjaksi', 'Jl. Nangka, Wonowaru, Wonosewu, Jakarta', '082453875999'),
(6, 'Seno Ratri Jaya', 'Jl. Nangka, Wonowaru, Wonosewu, Jakarta', '082453875999'),
(7, 'Hendro Wirawan', 'Jl. Nangka, Wonowaru, Wonosewu, Jakarta', '082453875999'),
(8, 'Agus Pranata', 'Jl. Nangka, Wonowaru, Wonosewu, Jakarta', '082453875999'),
(9, 'Aryan aldo', 'Jl. Nangka, Wonowaru, Wonosewu, Jakarta', '082453875999'),
(10, 'Basuki Riu', 'Jl. Nangka, Wonowaru, Wonosewu, Jakarta', '082453875999'),
(11, 'dadang rendang', 'Jl. Nangka, Wonowaru, Wonosewu, Jakarta', '082453875999'),
(12, 'dadang ariangto', 'Jl. Nangka, Wonowaru, Wonosewu, Jakarta', '082453875999');

-- --------------------------------------------------------

--
-- Table structure for table `tb_penjualan`
--

CREATE TABLE `tb_penjualan` (
  `PenjualanId` varchar(11) NOT NULL,
  `TanggalPenjualan` datetime NOT NULL,
  `TotalHarga` decimal(10,0) NOT NULL,
  `PelangganId` int NOT NULL,
  `UserId` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tb_penjualan`
--

INSERT INTO `tb_penjualan` (`PenjualanId`, `TanggalPenjualan`, `TotalHarga`, `PelangganId`, `UserId`) VALUES
('2510250001', '2025-10-26 05:12:19', 75000, 2, 1),
('2510260002', '2025-10-25 18:43:29', 70000, 3, 1),
('2510260003', '2025-10-26 05:39:22', 50000, 4, 1),
('2510290004', '2025-10-29 16:14:32', 20000, 6, 1);

-- --------------------------------------------------------

--
-- Table structure for table `tb_produk`
--

CREATE TABLE `tb_produk` (
  `ProdukId` int NOT NULL,
  `NamaProduk` varchar(225) NOT NULL,
  `Harga` decimal(10,0) NOT NULL,
  `Stok` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tb_produk`
--

INSERT INTO `tb_produk` (`ProdukId`, `NamaProduk`, `Harga`, `Stok`) VALUES
(2, 'Keripik Singkong', 10000, 40),
(3, 'Sabun Bolong', 5000, 25);

-- --------------------------------------------------------

--
-- Table structure for table `tb_user`
--

CREATE TABLE `tb_user` (
  `UserId` int NOT NULL,
  `email` varchar(225) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('Admin','Petugas') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tb_user`
--

INSERT INTO `tb_user` (`UserId`, `email`, `username`, `password`, `role`) VALUES
(1, 'Admin', 'Admin', '25d55ad283aa400af464c76d713c07ad', 'Admin'),
(3, 'Kasir1@gmail.com', 'Kasir 1', '25d55ad283aa400af464c76d713c07ad', 'Petugas'),
(5, 'Kasir2@gmail.com', 'Kasir 2', '', 'Petugas');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tb_detail_penjualan`
--
ALTER TABLE `tb_detail_penjualan`
  ADD PRIMARY KEY (`DetailId`),
  ADD KEY `penjualanok` (`PenjualanId`),
  ADD KEY `ProdukId` (`ProdukId`);

--
-- Indexes for table `tb_pelanggan`
--
ALTER TABLE `tb_pelanggan`
  ADD PRIMARY KEY (`PelangganId`);

--
-- Indexes for table `tb_penjualan`
--
ALTER TABLE `tb_penjualan`
  ADD PRIMARY KEY (`PenjualanId`),
  ADD KEY `userok` (`UserId`),
  ADD KEY `pelanggaok` (`PelangganId`);

--
-- Indexes for table `tb_produk`
--
ALTER TABLE `tb_produk`
  ADD PRIMARY KEY (`ProdukId`);

--
-- Indexes for table `tb_user`
--
ALTER TABLE `tb_user`
  ADD PRIMARY KEY (`UserId`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tb_detail_penjualan`
--
ALTER TABLE `tb_detail_penjualan`
  MODIFY `DetailId` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- AUTO_INCREMENT for table `tb_pelanggan`
--
ALTER TABLE `tb_pelanggan`
  MODIFY `PelangganId` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `tb_produk`
--
ALTER TABLE `tb_produk`
  MODIFY `ProdukId` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tb_user`
--
ALTER TABLE `tb_user`
  MODIFY `UserId` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `tb_detail_penjualan`
--
ALTER TABLE `tb_detail_penjualan`
  ADD CONSTRAINT `ProdukId` FOREIGN KEY (`ProdukId`) REFERENCES `tb_produk` (`ProdukId`);

--
-- Constraints for table `tb_penjualan`
--
ALTER TABLE `tb_penjualan`
  ADD CONSTRAINT `pelanggaok` FOREIGN KEY (`PelangganId`) REFERENCES `tb_pelanggan` (`PelangganId`),
  ADD CONSTRAINT `userok` FOREIGN KEY (`UserId`) REFERENCES `tb_user` (`UserId`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
