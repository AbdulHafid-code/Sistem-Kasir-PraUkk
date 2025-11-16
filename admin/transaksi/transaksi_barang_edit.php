<?php
include "../../config/koneksi.php";

$DetailId = $_POST['DetailId'];
$ProdukId = $_POST['ProdukId'];
$PenjualanId = $_POST['PenjualanId'];
$JumlahBaru = $_POST['Jumlah'];

// data lama
$cek = mysqli_query($koneksi, "SELECT * FROM tb_detail_penjualan WHERE DetailId='$DetailId'");
$data = mysqli_fetch_assoc($cek);

$JumlahLama = $data['JumlahProduk'];

// ambil produknya
$produk = mysqli_query($koneksi, "SELECT * FROM tb_produk WHERE ProdukId='$ProdukId'");
$p = mysqli_fetch_assoc($produk);

// menghitung stok
$stokBaru = $p['Stok'] + $JumlahLama - $JumlahBaru;

if ($stokBaru < 0) {
    echo "<script>alert('Stok tidak mencukupi!');history.back();</script>";
    exit;
}

// mengupdate produk di tabel produk
mysqli_query($koneksi, "UPDATE tb_produk SET Stok='$stokBaru' WHERE ProdukId='$ProdukId'");

// total harganya
$SubTotal = $JumlahBaru * $p['Harga'];

// mengupdate detail transaksi di tabel detail_penjualan sesuai DetailIdnya
mysqli_query($koneksi, "UPDATE tb_detail_penjualan 
    SET JumlahProduk='$JumlahBaru', SubTotal='$SubTotal' 
    WHERE DetailId='$DetailId'");

// cek dari mana datang (tambah atau edit)
$from = $_POST['edit'] ?? 'tambah'; // default 'tambah'

// redirect sesuai halaman
if ($from === 'edit') {
    header("Location: transaksi_edit.php?NomorTransaksi=$PenjualanId");
} else {
    header("Location: transaksi_tambah.php?NomorTransaksi=$PenjualanId");
}
exit;
