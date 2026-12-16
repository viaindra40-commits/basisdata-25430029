-- =====================================================================
-- install_uts_25430029.sql
-- UTS Proyek Tahap 1: pasang seluruh basis data Perpustakaan Kampus dari nol.
-- Nama : Hamid Indra Nugroho    NIM : 25430029    Kelas : B
-- Basis data : perpus_029       Akun kerja : dev_029
--
-- Jalankan dari folder repositori (SOURCE memakai path relatif):
--   mysql -u dev_029 -p
--   SOURCE install_uts_25430029.sql;
--
-- Urutan: DDL (hapus tabel lama + buat tabel) lalu data sampel.
-- =====================================================================

SOURCE p05_ddl_25430029.sql;
SOURCE p06_data_25430029.sql;
