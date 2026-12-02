<?php

include "koneksi.php";

if (isset($_POST['pesan'])) {

    $id_siswa = $_POST['id_siswa'];
    $pesan = $_POST['pesan'];

    mysqli_query($conn, "INSERT INTO diskusi (id_siswa, pesan) VALUES ('$id_siswa','$pesan')");

    echo "Pesan Terkirim!";

} else {

    $hasil = mysqli_query($conn, "SELECT diskusi.*, siswa.nama FROM diskusi JOIN siswa ON diskusi.id_siswa = siswa.id_siswa ORDER BY tanggal DESC");
    $data = [];

    while ($row = mysqli_fetch_assoc($hasil)) {
        $data[] = $row;
    }

    echo json_encode($data);

}

?>