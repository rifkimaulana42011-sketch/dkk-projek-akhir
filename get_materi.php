<?php

include "koneksi.php";

$hasil = mysqli_query($conn, "SELECT * FROM materi");
$data = [];

while ($row = mysqli_fetch_assoc($hasil)) {
    $data[] = $row;
}

echo json_encode($data);

?>