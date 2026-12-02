<?php

include "koneksi.php";

$nama = $_POST['nama'];
$email = $_POST['email'];
$password = $_POST['password'];
$kelas = $_POST['kelas'];

mysqli_query($conn, "INSERT INTO users (email, password, role) VALUES ('$email','$password','siswa')");
$id_user = mysqli_insert_id($conn);

mysqli_query($conn, "INSERT INTO siswa (nama, kelas, id_user) VALUES ('$nama','$kelas','$id_user')");

echo "Akun Berhasil Dibuat!";

?>