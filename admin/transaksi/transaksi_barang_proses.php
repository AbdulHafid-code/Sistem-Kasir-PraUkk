<?php

include '../../config/koneksi.php';

$PenjualanId = $_POST['nomorTransaksi'];
$TotalHarga = $_POST['total'];
$UserId = $_POST['UserId'];
$TanggalPenjualan = $_POST['Tanggal'] ?? date('Y-m-d H:i:s');
$PelangganId = $_POST['pelanggan'] ?? null;

$cek = mysqli_query($koneksi, "SELECT PenjualanId FROM tb_penjualan WHERE PenjualanId = '$PenjualanId'");
if (mysqli_num_rows($cek) > 0) {
    mysqli_query(
        $koneksi,
        "UPDATE tb_penjualan 
         SET TotalHarga = '$TotalHarga', 
             PelangganId = '$PelangganId', 
             UserId = '$UserId', 
             TanggalPenjualan = '$TanggalPenjualan'
         WHERE PenjualanId = '$PenjualanId'"
    );
} else {
    mysqli_query(
        $koneksi,
        "INSERT INTO tb_penjualan 
        (PenjualanId, TanggalPenjualan, TotalHarga, PelangganId, UserId) 
        VALUES 
        ('$PenjualanId', '$TanggalPenjualan', '$TotalHarga', '$PelangganId', '$UserId')"
    );
}

header("location: transaksi_data.php");
exit;