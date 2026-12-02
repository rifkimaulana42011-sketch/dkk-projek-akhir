CREATE DATABASE dkk_projek_akhir;
USE dkk_projek_akhir;

CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  email VARCHAR(100) NOT NULL,
  password VARCHAR(100) NOT NULL,
  role VARCHAR(20) NOT NULL
);

CREATE TABLE siswa (
  id_siswa INT AUTO_INCREMENT PRIMARY KEY,
  nama VARCHAR(100) NOT NULL,
  kelas VARCHAR(20) NOT NULL,
  id_user INT,
  FOREIGN KEY (id_user) REFERENCES users(id)
);

CREATE TABLE guruadmin (
  id_guru INT AUTO_INCREMENT PRIMARY KEY,
  nama VARCHAR(100) NOT NULL,
  id_user INT,
  FOREIGN KEY (id_user) REFERENCES users(id)
);

CREATE TABLE kelas (
  id_kelas INT AUTO_INCREMENT PRIMARY KEY,
  nama_kelas VARCHAR(50) NOT NULL,
  id_guru INT,
  FOREIGN KEY (id_guru) REFERENCES guruadmin(id_guru)
);

CREATE TABLE daftar_kelas (
  id_daftar INT AUTO_INCREMENT PRIMARY KEY,
  id_siswa INT,
  id_kelas INT,
  FOREIGN KEY (id_siswa) REFERENCES siswa(id_siswa),
  FOREIGN KEY (id_kelas) REFERENCES kelas(id_kelas)
);

CREATE TABLE materi (
  id_materi INT AUTO_INCREMENT PRIMARY KEY,
  judul_materi VARCHAR(100) NOT NULL,
  file_materi VARCHAR(100),
  id_kelas INT,
  id_guru INT,
  FOREIGN KEY (id_kelas) REFERENCES kelas(id_kelas),
  FOREIGN KEY (id_guru) REFERENCES guruadmin(id_guru)
);

CREATE TABLE jadwal (
  id_jadwal INT AUTO_INCREMENT PRIMARY KEY,
  id_kelas INT,
  hari VARCHAR(20) NOT NULL,
  jam_mulai TIME NOT NULL,
  jam_selesai TIME NOT NULL,
  FOREIGN KEY (id_kelas) REFERENCES kelas(id_kelas)
);
CREATE TABLE kuis (
  id_kuis INT AUTO_INCREMENT PRIMARY KEY,
  judul VARCHAR(100) NOT NULL,
  id_materi INT,
  FOREIGN KEY (id_materi) REFERENCES materi(id_materi)
);

CREATE TABLE nilai (
  id_nilai INT AUTO_INCREMENT PRIMARY KEY,
  id_siswa INT,
  id_kuis INT,
  skor INT,
  FOREIGN KEY (id_siswa) REFERENCES siswa(id_siswa),
  FOREIGN KEY (id_kuis) REFERENCES kuis(id_kuis)
);

CREATE TABLE diskusi (
  id_diskusi INT AUTO_INCREMENT PRIMARY KEY,
  id_siswa INT,
  pesan TEXT,
  tanggal DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (id_siswa) REFERENCES siswa(id_siswa)
);
CREATE TABLE pengumuman (
  id_pengumuman INT AUTO_INCREMENT PRIMARY KEY,
  judul VARCHAR(100),
  pesan TEXT,
  tanggal DATETIME DEFAULT CURRENT_TIMESTAMP
);
