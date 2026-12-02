<?php

include "koneksi.php";

$email = $_POST['email'];
$password = $_POST['password'];

$query = "SELECT * FROM users WHERE email='$email' AND password='$password'";
$hasil = mysqli_query($conn, $query);

if (mysqli_num_rows($hasil) > 0) {
    $user = mysqli_fetch_assoc($hasil);
    echo json_encode(["status" => "sukses", "role" => $user['role'], "id" => $user['id']]);
} else {
    echo json_encode(["status" => "gagal", "pesan" => "Email / Password Salah"]);
}

?>