<?php

include "koneksi.php";

$id_siswa = $_POST['id_siswa'];
$id_kuis = $_POST['id_kuis'];
$skor = $_POST['skor'];

mysqli_query($conn, "INSERT INTO nilai (id_siswa, id_kuis, skor) VALUES ('$id_siswa','$id_kuis','$skor')");

echo "Nilai Tersimpan!";

?>