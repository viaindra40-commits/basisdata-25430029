-- =====================================================================
-- p06_data_25430029.sql
-- Milestone Proyek 6: data sampel Perpustakaan Kampus
-- Nama : Hamid Indra Nugroho    NIM : 25430029    Kelas : B
-- Basis data : perpus_029       Akun kerja : dev_029
-- Jalankan   : mysql -u dev_029 -p perpus_029 < p05_ddl_25430029.sql
--              mysql -u dev_029 -p perpus_029 < p06_data_25430029.sql
-- Dapat dibangun ulang: jalankan DDL Modul 5 lebih dulu (blok DROP di awal)
-- sehingga tabel kosong dan AUTO_INCREMENT mulai dari 1, lalu skrip ini.
-- Parameter P = 3 (NIM 25430029): tabel transaksi utama (peminjaman)
-- berisi 10 x P = 30 baris, denda Rp3.000/hari (AB-09), maks 5 eksemplar (AB-04).
-- Urutan: induk dahulu (petugas, anggota, pemasok, buku, pengarang),
-- lalu anak (penerimaan, eksemplar, peminjaman, detail, sanksi).
-- Data bersifat fiktif.
-- =====================================================================

USE perpus_029;

-- 1. petugas: INSERT satu baris, lalu banyak baris

INSERT INTO petugas (nomor_petugas, nama_petugas, peran_petugas, no_hp_petugas)
VALUES ('PT-01', 'Hamid Nugroho', 'Kepala', '0812-1000-0001');

INSERT INTO petugas (nomor_petugas, nama_petugas, peran_petugas, no_hp_petugas) VALUES
  ('PT-02', 'Rina Kusumawati', 'Petugas', '0812-1000-0002'),
  ('PT-03', 'Budi Santoso', 'Petugas', '0812-1000-0003'),
  ('PT-04', 'Sari Wulandari', 'Petugas', '0812-1000-0004'),
  ('PT-05', 'Agus Prasetyo', 'Petugas', '0812-1000-0005');

-- 2. anggota (8 mahasiswa, 2 dosen; AB-02)

INSERT INTO anggota (nomor_anggota, nim_anggota, nidn_anggota, nama_anggota, jenis_anggota,
                     prodi_unit_anggota, tanggal_daftar_anggota, status_anggota) VALUES
  ('AG-0101', '25430011', NULL, 'Ayu Lestari', 'Mahasiswa', 'Ilmu Komputer', '2026-08-10', 'Aktif'),
  ('AG-0102', '25430012', NULL, 'Bagas Pratama', 'Mahasiswa', 'Sistem Informasi', '2026-08-10', 'Aktif'),
  ('AG-0103', '25430013', NULL, 'Citra Maharani', 'Mahasiswa', 'Teknik Informatika', '2026-08-11', 'Aktif'),
  ('AG-0104', '25430014', NULL, 'Dimas Aryo Wibowo', 'Mahasiswa', 'Ilmu Komputer', '2026-08-12', 'Aktif'),
  ('AG-0105', '25430015', NULL, 'Eka Nurhaliza', 'Mahasiswa', 'Sistem Informasi', '2026-08-12', 'Aktif'),
  ('AG-0106', '25430016', NULL, 'Fajar Ramadhan', 'Mahasiswa', 'Teknik Informatika', '2026-08-13', 'Aktif'),
  ('AG-0107', '25430017', NULL, 'Gita Savitri', 'Mahasiswa', 'Ilmu Komputer', '2026-08-13', 'Ditangguhkan'),
  ('AG-0108', '25430018', NULL, 'Hendra Kusuma', 'Mahasiswa', 'Sistem Informasi', '2026-08-14', 'Nonaktif'),
  ('AG-0109', NULL, '0715078402', 'Indah Permatasari, M.Kom.', 'Dosen', 'Ilmu Komputer', '2026-08-14', 'Aktif'),
  ('AG-0110', NULL, '0728127305', 'Joko Santoso, M.T.', 'Dosen', 'Teknik Informatika', '2026-08-17', 'Aktif');

-- 3. pemasok

INSERT INTO pemasok (kode_pemasok, nama_pemasok, alamat_pemasok, telepon_pemasok) VALUES
  ('PS-001', 'Penerbit Informatika Bandung', 'Jl. Geger Kalong 12, Bandung', '022-5550101'),
  ('PS-002', 'PT Andi Offset', 'Jl. Beo 38, Yogyakarta', '0274-5550102'),
  ('PS-003', 'Penerbit Erlangga Pusat', 'Jl. Kramat IV 11, Jakarta', '021-5550103'),
  ('PS-004', 'CV Graha Ilmu Nusantara', 'Jl. Kaliurang 7, Yogyakarta', '0274-5550104'),
  ('PS-005', 'Penerbit Salemba Teknik', 'Jl. Salemba 4, Jakarta', '021-5550105');

-- 4. buku (12 judul)

INSERT INTO buku (kode_buku, isbn_buku, judul_buku, penerbit_buku, tahun_terbit_buku, kategori_buku) VALUES
  ('BK-0001', '9786020001011', 'Basis Data Relasional', 'Informatika', 2021, 'Komputer'),
  ('BK-0002', '9786020001028', 'Algoritma dan Pemrograman', 'Andi', 2020, 'Komputer'),
  ('BK-0003', '9786020001035', 'Struktur Data', 'Informatika', 2019, 'Komputer'),
  ('BK-0004', '9786020001042', 'Jaringan Komputer', 'Erlangga', 2022, 'Komputer'),
  ('BK-0005', '9786020001059', 'Sistem Operasi', 'Andi', 2018, 'Komputer'),
  ('BK-0006', '9786020001066', 'Rekayasa Perangkat Lunak', 'Erlangga', 2021, 'Komputer'),
  ('BK-0007', '9786020001073', 'Kecerdasan Buatan', 'Graha Ilmu', 2023, 'Komputer'),
  ('BK-0008', '9786020001080', 'Statistika Dasar', 'Salemba', 2017, 'Matematika'),
  ('BK-0009', '9786020001097', 'Kalkulus Dasar', 'Salemba', 2016, 'Matematika'),
  ('BK-0010', '9786020001103', 'Matematika Diskrit', 'Erlangga', 2020, 'Matematika'),
  ('BK-0011', '9786020001110', 'Pemrograman Web', 'Andi', 2022, 'Komputer'),
  ('BK-0012', '9786020001127', 'Keamanan Informasi', 'Graha Ilmu', 2023, 'Komputer');

-- 5. pengarang dan relasi buku_pengarang (banyak-ke-banyak)

INSERT INTO pengarang (nama_pengarang) VALUES
  ('Surya Wijaya'),
  ('Lina Marlina'),
  ('Rahmat Hidayat'),
  ('Teguh Santoso'),
  ('Maya Anggraini'),
  ('Dedi Kurniawan'),
  ('Putri Handayani'),
  ('Wahyu Nugraha'),
  ('Ratna Dewi'),
  ('Bambang Setiawan');

INSERT INTO buku_pengarang (id_buku, id_pengarang) VALUES
  (1, 1),
  (2, 2),
  (2, 3),
  (3, 4),
  (4, 5),
  (5, 6),
  (6, 7),
  (6, 8),
  (7, 9),
  (8, 10),
  (9, 3),
  (10, 2),
  (11, 8),
  (12, 5);

-- 6. penerimaan buku (PB-06): nota, lalu detail dengan INSERT ... SELECT

INSERT INTO penerimaan (nomor_nota_penerimaan, tanggal_terima_penerimaan, id_pemasok, id_petugas) VALUES
  ('NT-2608-001', '2026-08-17', 1, 2),
  ('NT-2608-002', '2026-08-24', 2, 3),
  ('NT-2608-003', '2026-08-31', 3, 2),
  ('NT-2609-004', '2026-09-02', 4, 4),
  ('NT-2609-005', '2026-09-03', 5, 3);

INSERT INTO detail_penerimaan (id_penerimaan, id_buku, jumlah_diterima_detail_penerimaan)
SELECT n.id_penerimaan, b.id_buku, 3 FROM penerimaan n JOIN buku b ON b.kode_buku = 'BK-0001'
WHERE n.nomor_nota_penerimaan = 'NT-2608-001';
INSERT INTO detail_penerimaan (id_penerimaan, id_buku, jumlah_diterima_detail_penerimaan)
SELECT n.id_penerimaan, b.id_buku, 2 FROM penerimaan n JOIN buku b ON b.kode_buku = 'BK-0003'
WHERE n.nomor_nota_penerimaan = 'NT-2608-001';
INSERT INTO detail_penerimaan (id_penerimaan, id_buku, jumlah_diterima_detail_penerimaan)
SELECT n.id_penerimaan, b.id_buku, 1 FROM penerimaan n JOIN buku b ON b.kode_buku = 'BK-0012'
WHERE n.nomor_nota_penerimaan = 'NT-2608-001';
INSERT INTO detail_penerimaan (id_penerimaan, id_buku, jumlah_diterima_detail_penerimaan)
SELECT n.id_penerimaan, b.id_buku, 3 FROM penerimaan n JOIN buku b ON b.kode_buku = 'BK-0002'
WHERE n.nomor_nota_penerimaan = 'NT-2608-002';
INSERT INTO detail_penerimaan (id_penerimaan, id_buku, jumlah_diterima_detail_penerimaan)
SELECT n.id_penerimaan, b.id_buku, 2 FROM penerimaan n JOIN buku b ON b.kode_buku = 'BK-0005'
WHERE n.nomor_nota_penerimaan = 'NT-2608-002';
INSERT INTO detail_penerimaan (id_penerimaan, id_buku, jumlah_diterima_detail_penerimaan)
SELECT n.id_penerimaan, b.id_buku, 2 FROM penerimaan n JOIN buku b ON b.kode_buku = 'BK-0011'
WHERE n.nomor_nota_penerimaan = 'NT-2608-002';
INSERT INTO detail_penerimaan (id_penerimaan, id_buku, jumlah_diterima_detail_penerimaan)
SELECT n.id_penerimaan, b.id_buku, 2 FROM penerimaan n JOIN buku b ON b.kode_buku = 'BK-0004'
WHERE n.nomor_nota_penerimaan = 'NT-2608-003';
INSERT INTO detail_penerimaan (id_penerimaan, id_buku, jumlah_diterima_detail_penerimaan)
SELECT n.id_penerimaan, b.id_buku, 2 FROM penerimaan n JOIN buku b ON b.kode_buku = 'BK-0006'
WHERE n.nomor_nota_penerimaan = 'NT-2608-003';
INSERT INTO detail_penerimaan (id_penerimaan, id_buku, jumlah_diterima_detail_penerimaan)
SELECT n.id_penerimaan, b.id_buku, 2 FROM penerimaan n JOIN buku b ON b.kode_buku = 'BK-0010'
WHERE n.nomor_nota_penerimaan = 'NT-2608-003';
INSERT INTO detail_penerimaan (id_penerimaan, id_buku, jumlah_diterima_detail_penerimaan)
SELECT n.id_penerimaan, b.id_buku, 2 FROM penerimaan n JOIN buku b ON b.kode_buku = 'BK-0007'
WHERE n.nomor_nota_penerimaan = 'NT-2609-004';
INSERT INTO detail_penerimaan (id_penerimaan, id_buku, jumlah_diterima_detail_penerimaan)
SELECT n.id_penerimaan, b.id_buku, 2 FROM penerimaan n JOIN buku b ON b.kode_buku = 'BK-0008'
WHERE n.nomor_nota_penerimaan = 'NT-2609-005';
INSERT INTO detail_penerimaan (id_penerimaan, id_buku, jumlah_diterima_detail_penerimaan)
SELECT n.id_penerimaan, b.id_buku, 2 FROM penerimaan n JOIN buku b ON b.kode_buku = 'BK-0009'
WHERE n.nomor_nota_penerimaan = 'NT-2609-005';

-- 7. eksemplar (25 buah, status akhir sesuai riwayat transaksi pada bagian 8)

INSERT INTO eksemplar (no_eksemplar, kondisi_eksemplar, status_eksemplar, tanggal_masuk_eksemplar, lokasi_rak_eksemplar, id_buku) VALUES
  ('EKS-000101', 'Baik', 'Dipinjam', '2026-08-17', 'A-01-1', 1),
  ('EKS-000102', 'Baik', 'Tersedia', '2026-08-17', 'A-01-2', 1),
  ('EKS-000103', 'Baik', 'Tersedia', '2026-08-17', 'A-01-3', 1),
  ('EKS-000104', 'Rusak ringan', 'Dipinjam', '2026-08-24', 'A-02-1', 2),
  ('EKS-000105', 'Baik', 'Tersedia', '2026-08-24', 'A-02-2', 2),
  ('EKS-000106', 'Baik', 'Tersedia', '2026-08-24', 'A-02-3', 2),
  ('EKS-000107', 'Baik', 'Tersedia', '2026-08-17', 'A-03-1', 3),
  ('EKS-000108', 'Rusak ringan', 'Tersedia', '2026-08-17', 'A-03-2', 3),
  ('EKS-000109', 'Rusak ringan', 'Dipinjam', '2026-08-31', 'B-01-1', 4),
  ('EKS-000110', 'Baik', 'Tersedia', '2026-08-31', 'B-01-2', 4),
  ('EKS-000111', 'Baik', 'Tersedia', '2026-08-24', 'B-02-1', 5),
  ('EKS-000112', 'Baik', 'Tersedia', '2026-08-24', 'B-02-2', 5),
  ('EKS-000113', 'Baik', 'Tersedia', '2026-08-31', 'B-03-1', 6),
  ('EKS-000114', 'Baik', 'Tersedia', '2026-08-31', 'B-03-2', 6),
  ('EKS-000115', 'Baik', 'Tersedia', '2026-09-02', 'B-04-1', 7),
  ('EKS-000116', 'Baik', 'Dipinjam', '2026-09-02', 'B-04-2', 7),
  ('EKS-000117', 'Baik', 'Tersedia', '2026-09-03', 'C-01-1', 8),
  ('EKS-000118', 'Baik', 'Tersedia', '2026-09-03', 'C-01-2', 8),
  ('EKS-000119', 'Baik', 'Tersedia', '2026-09-03', 'C-02-1', 9),
  ('EKS-000120', 'Baik', 'Tersedia', '2026-09-03', 'C-02-2', 9),
  ('EKS-000121', 'Rusak berat', 'Diperbaiki', '2026-08-31', 'C-03-1', 10),
  ('EKS-000122', 'Baik', 'Dipinjam', '2026-08-31', 'C-03-2', 10),
  ('EKS-000123', 'Baik', 'Dipinjam', '2026-08-24', 'A-04-1', 11),
  ('EKS-000124', 'Baik', 'Hilang', '2026-08-24', 'A-04-2', 11),
  ('EKS-000125', 'Baik', 'Dipinjam', '2026-08-17', 'B-05-1', 12);

-- 8. peminjaman: 10 x P = 30 baris, tersebar pada 30 tanggal berbeda (2026-09-07 s.d. 2026-12-02)

INSERT INTO peminjaman (nomor_peminjaman, tanggal_pinjam_peminjaman, tanggal_jatuh_tempo_peminjaman,
                       status_peminjaman, id_anggota, id_petugas) VALUES
  ('PJM-2609-0001', '2026-09-07', '2026-09-14', 'Selesai', 3, 4),
  ('PJM-2609-0002', '2026-09-08', '2026-09-15', 'Selesai', 7, 4),
  ('PJM-2609-0003', '2026-09-10', '2026-09-17', 'Selesai', 1, 4),
  ('PJM-2609-0004', '2026-09-14', '2026-09-21', 'Selesai', 6, 2),
  ('PJM-2609-0005', '2026-09-15', '2026-10-15', 'Selesai', 9, 4),
  ('PJM-2609-0006', '2026-09-17', '2026-09-24', 'Dibatalkan', 8, 4),
  ('PJM-2609-0007', '2026-09-22', '2026-09-29', 'Selesai', 7, 3),
  ('PJM-2609-0008', '2026-09-25', '2026-10-02', 'Selesai', 5, 4),
  ('PJM-2609-0009', '2026-09-28', '2026-10-05', 'Selesai', 1, 3),
  ('PJM-2609-0010', '2026-09-29', '2026-10-06', 'Selesai', 6, 3),
  ('PJM-2609-0011', '2026-09-30', '2026-10-07', 'Selesai', 2, 3),
  ('PJM-2610-0001', '2026-10-05', '2026-10-12', 'Selesai', 4, 3),
  ('PJM-2610-0002', '2026-10-07', '2026-11-06', 'Selesai', 10, 3),
  ('PJM-2610-0003', '2026-10-09', '2026-10-16', 'Selesai', 7, 5),
  ('PJM-2610-0004', '2026-10-12', '2026-10-19', 'Selesai', 5, 2),
  ('PJM-2610-0005', '2026-10-15', '2026-10-22', 'Selesai', 4, 2),
  ('PJM-2610-0006', '2026-10-19', '2026-10-26', 'Selesai', 6, 3),
  ('PJM-2610-0007', '2026-10-22', '2026-10-29', 'Selesai', 5, 2),
  ('PJM-2610-0008', '2026-10-26', '2026-11-02', 'Selesai', 5, 3),
  ('PJM-2610-0009', '2026-10-29', '2026-11-05', 'Selesai', 3, 4),
  ('PJM-2611-0001', '2026-11-02', '2026-11-09', 'Selesai', 3, 3),
  ('PJM-2611-0002', '2026-11-04', '2026-11-11', 'Selesai', 4, 5),
  ('PJM-2611-0003', '2026-11-09', '2026-11-16', 'Berjalan', 7, 4),
  ('PJM-2611-0004', '2026-11-12', '2026-11-19', 'Selesai', 4, 4),
  ('PJM-2611-0005', '2026-11-16', '2026-11-23', 'Selesai', 1, 2),
  ('PJM-2611-0006', '2026-11-19', '2026-11-26', 'Selesai', 5, 4),
  ('PJM-2611-0007', '2026-11-23', '2026-11-30', 'Berjalan', 3, 2),
  ('PJM-2611-0008', '2026-11-25', '2026-12-02', 'Berjalan', 1, 3),
  ('PJM-2611-0009', '2026-11-27', '2026-12-04', 'Selesai', 6, 5),
  ('PJM-2612-0001', '2026-12-02', '2027-01-01', 'Berjalan', 9, 4);

-- 9. detail_peminjaman (54 baris). Kolom kembali kosong untuk buku yang belum kembali.

INSERT INTO detail_peminjaman (id_peminjaman, id_eksemplar, tanggal_kembali_detail_peminjaman,
   kondisi_kembali_detail_peminjaman, catatan_pemeriksaan_detail_peminjaman, id_petugas_kembali) VALUES
  (1, 11, '2026-09-14', 'Baik', NULL, '3'),
  (1, 1, '2026-09-09', 'Baik', NULL, '2'),
  (2, 7, '2026-09-10', 'Baik', NULL, '4'),
  (2, 5, '2026-09-11', 'Baik', NULL, '3'),
  (3, 12, '2026-09-14', 'Baik', NULL, '2'),
  (3, 3, '2026-09-15', 'Baik', NULL, '2'),
  (4, 8, '2026-09-21', 'Rusak ringan', 'Sampul lecet, halaman utuh', '5'),
  (4, 10, '2026-09-16', 'Baik', NULL, '4'),
  (5, 25, '2026-10-05', 'Baik', NULL, '5'),
  (6, 9, NULL, NULL, NULL, NULL),
  (7, 16, '2026-09-28', 'Baik', NULL, '2'),
  (7, 20, '2026-10-01', 'Baik', NULL, '4'),
  (8, 2, '2026-10-01', 'Baik', NULL, '4'),
  (8, 3, '2026-10-01', 'Baik', NULL, '3'),
  (9, 14, '2026-09-30', 'Baik', NULL, '5'),
  (10, 21, '2026-10-06', 'Rusak berat', 'Sampul robek dan halaman terlepas, tidak layak pinjam', '3'),
  (10, 19, '2026-10-05', 'Baik', NULL, '3'),
  (11, 4, '2026-10-05', 'Baik', NULL, '3'),
  (11, 10, '2026-10-02', 'Baik', NULL, '4'),
  (11, 15, '2026-10-05', 'Baik', NULL, '4'),
  (11, 18, '2026-10-11', 'Baik', NULL, '2'),
  (11, 24, '2026-10-10', 'Baik', NULL, '3'),
  (12, 17, '2026-10-13', 'Baik', NULL, '4'),
  (12, 23, '2026-10-09', 'Baik', NULL, '5'),
  (13, 4, '2026-10-09', 'Baik', NULL, '3'),
  (14, 9, '2026-10-13', 'Rusak ringan', 'Sampul lecet, halaman utuh', '4'),
  (15, 11, '2026-10-19', 'Baik', NULL, '3'),
  (15, 25, '2026-10-19', 'Baik', NULL, '2'),
  (16, 20, '2026-10-19', 'Baik', NULL, '3'),
  (16, 18, '2026-10-19', 'Baik', NULL, '2'),
  (17, 13, '2026-10-26', 'Baik', NULL, '4'),
  (17, 3, '2026-10-31', 'Baik', NULL, '3'),
  (18, 11, '2026-10-29', 'Baik', NULL, '4'),
  (18, 25, '2026-10-26', 'Baik', NULL, '5'),
  (19, 19, '2026-11-02', 'Baik', NULL, '2'),
  (19, 4, '2026-11-02', 'Baik', NULL, '4'),
  (20, 10, '2026-11-03', 'Baik', NULL, '5'),
  (20, 12, '2026-11-02', 'Baik', NULL, '2'),
  (20, 23, '2026-11-02', 'Baik', NULL, '3'),
  (21, 2, '2026-11-09', 'Baik', NULL, '4'),
  (21, 3, '2026-11-10', 'Baik', NULL, '2'),
  (22, 19, '2026-11-09', 'Baik', NULL, '4'),
  (23, 24, NULL, NULL, 'Eksemplar dinyatakan hilang oleh anggota', NULL),
  (24, 4, '2026-11-16', 'Rusak ringan', 'Sampul lecet, halaman utuh', '3'),
  (25, 6, '2026-11-20', 'Baik', NULL, '5'),
  (26, 11, '2026-11-23', 'Baik', NULL, '5'),
  (27, 22, NULL, NULL, NULL, NULL),
  (27, 25, NULL, NULL, NULL, NULL),
  (27, 23, NULL, NULL, NULL, NULL),
  (28, 4, NULL, NULL, NULL, NULL),
  (29, 5, '2026-12-03', 'Baik', NULL, '4'),
  (30, 9, NULL, NULL, NULL, NULL),
  (30, 16, NULL, NULL, NULL, NULL),
  (30, 1, NULL, NULL, NULL, NULL);

-- 10. sanksi (AB-09, AB-10, AB-11): ditetapkan Kepala (PT-01), INSERT ... SELECT dari detail_peminjaman

INSERT INTO sanksi (nomor_sanksi, jenis_sanksi, nominal_sanksi, tanggal_sanksi, status_lunas_sanksi,
                    tanggal_lunas_sanksi, id_peminjaman, id_eksemplar, id_petugas)
SELECT 'SK-2610-001', 'Denda', '6000', '2026-10-01', 'Ya', '2026-10-03', d.id_peminjaman, d.id_eksemplar, 1
FROM detail_peminjaman d WHERE d.id_peminjaman = 7 AND d.id_eksemplar = 20;
INSERT INTO sanksi (nomor_sanksi, jenis_sanksi, nominal_sanksi, tanggal_sanksi, status_lunas_sanksi,
                    tanggal_lunas_sanksi, id_peminjaman, id_eksemplar, id_petugas)
SELECT 'SK-2610-002', 'Ganti buku', NULL, '2026-10-06', 'Ya', '2026-10-08', d.id_peminjaman, d.id_eksemplar, 1
FROM detail_peminjaman d WHERE d.id_peminjaman = 10 AND d.id_eksemplar = 21;
INSERT INTO sanksi (nomor_sanksi, jenis_sanksi, nominal_sanksi, tanggal_sanksi, status_lunas_sanksi,
                    tanggal_lunas_sanksi, id_peminjaman, id_eksemplar, id_petugas)
SELECT 'SK-2610-003', 'Denda', '12000', '2026-10-11', 'Ya', '2026-10-14', d.id_peminjaman, d.id_eksemplar, 1
FROM detail_peminjaman d WHERE d.id_peminjaman = 11 AND d.id_eksemplar = 18;
INSERT INTO sanksi (nomor_sanksi, jenis_sanksi, nominal_sanksi, tanggal_sanksi, status_lunas_sanksi,
                    tanggal_lunas_sanksi, id_peminjaman, id_eksemplar, id_petugas)
SELECT 'SK-2610-004', 'Denda', '9000', '2026-10-10', 'Ya', '2026-10-10', d.id_peminjaman, d.id_eksemplar, 1
FROM detail_peminjaman d WHERE d.id_peminjaman = 11 AND d.id_eksemplar = 24;
INSERT INTO sanksi (nomor_sanksi, jenis_sanksi, nominal_sanksi, tanggal_sanksi, status_lunas_sanksi,
                    tanggal_lunas_sanksi, id_peminjaman, id_eksemplar, id_petugas)
SELECT 'SK-2610-005', 'Denda', '3000', '2026-10-13', 'Ya', '2026-10-14', d.id_peminjaman, d.id_eksemplar, 1
FROM detail_peminjaman d WHERE d.id_peminjaman = 12 AND d.id_eksemplar = 17;
INSERT INTO sanksi (nomor_sanksi, jenis_sanksi, nominal_sanksi, tanggal_sanksi, status_lunas_sanksi,
                    tanggal_lunas_sanksi, id_peminjaman, id_eksemplar, id_petugas)
SELECT 'SK-2610-006', 'Denda', '15000', '2026-10-31', 'Ya', '2026-11-02', d.id_peminjaman, d.id_eksemplar, 1
FROM detail_peminjaman d WHERE d.id_peminjaman = 17 AND d.id_eksemplar = 3;
INSERT INTO sanksi (nomor_sanksi, jenis_sanksi, nominal_sanksi, tanggal_sanksi, status_lunas_sanksi,
                    tanggal_lunas_sanksi, id_peminjaman, id_eksemplar, id_petugas)
SELECT 'SK-2611-001', 'Denda', '3000', '2026-11-10', 'Ya', '2026-11-10', d.id_peminjaman, d.id_eksemplar, 1
FROM detail_peminjaman d WHERE d.id_peminjaman = 21 AND d.id_eksemplar = 3;
INSERT INTO sanksi (nomor_sanksi, jenis_sanksi, nominal_sanksi, tanggal_sanksi, status_lunas_sanksi,
                    tanggal_lunas_sanksi, id_peminjaman, id_eksemplar, id_petugas)
SELECT 'SK-2611-002', 'Ganti buku', NULL, '2026-11-21', 'Belum', NULL, d.id_peminjaman, d.id_eksemplar, 1
FROM detail_peminjaman d WHERE d.id_peminjaman = 23 AND d.id_eksemplar = 24;

-- 11. rekap jumlah baris
SELECT 'petugas' AS tabel, COUNT(*) AS baris FROM petugas
UNION ALL SELECT 'anggota', COUNT(*) FROM anggota
UNION ALL SELECT 'pemasok', COUNT(*) FROM pemasok
UNION ALL SELECT 'buku', COUNT(*) FROM buku
UNION ALL SELECT 'pengarang', COUNT(*) FROM pengarang
UNION ALL SELECT 'buku_pengarang', COUNT(*) FROM buku_pengarang
UNION ALL SELECT 'penerimaan', COUNT(*) FROM penerimaan
UNION ALL SELECT 'detail_penerimaan', COUNT(*) FROM detail_penerimaan
UNION ALL SELECT 'eksemplar', COUNT(*) FROM eksemplar
UNION ALL SELECT 'peminjaman', COUNT(*) FROM peminjaman
UNION ALL SELECT 'detail_peminjaman', COUNT(*) FROM detail_peminjaman
UNION ALL SELECT 'sanksi', COUNT(*) FROM sanksi;
