-- Titik Analisis dan Latihan E | Database: perpus_029 | NIM 25430029
-- Jalankan satu per satu. Tulis perkiraan hasilmu sendiri sebelum menjalankan.

-- TA1 (GALAT): alias dipakai di WHERE. Diharapkan: ERROR 1054 Unknown column 'selisih_hari'
SELECT nomor_peminjaman, DATEDIFF(CURDATE(), tanggal_jatuh_tempo_peminjaman) AS selisih_hari
FROM peminjaman WHERE selisih_hari > 0 AND status_peminjaman = 'Berjalan';

-- TA1 (BENAR): syarat setara tanpa alias. Diharapkan (16 Des 2026): 3 baris (30, 16, 14 hari)
SELECT nomor_peminjaman, DATEDIFF(CURDATE(), tanggal_jatuh_tempo_peminjaman) AS selisih_hari
FROM peminjaman
WHERE DATEDIFF(CURDATE(), tanggal_jatuh_tempo_peminjaman) > 0 AND status_peminjaman = 'Berjalan'
ORDER BY selisih_hari DESC;

-- TA2 (a): = NULL. Diharapkan: 0 baris
SELECT nomor_anggota, nama_anggota FROM anggota WHERE nim_anggota = NULL;
-- TA2 (b): IS NULL. Diharapkan: 2 baris (kedua dosen)
SELECT nomor_anggota, nama_anggota FROM anggota WHERE nim_anggota IS NULL;
-- TA2 (c): string kosong. Diharapkan: 0 baris
SELECT nomor_anggota, nama_anggota FROM anggota WHERE nim_anggota = '';

-- E1: kapital + format rupiah. Diharapkan: 6 baris (hanya sanksi bernominal), urut terbesar
SELECT nomor_sanksi, UPPER(jenis_sanksi) AS jenis, CONCAT('Rp', FORMAT(nominal_sanksi, 0, 'id_ID')) AS nominal
FROM sanksi WHERE nominal_sanksi IS NOT NULL ORDER BY nominal_sanksi DESC;

-- E2 (SALAH): OR tanpa kurung. Diharapkan: 1 baris (Gita Savitri, mahasiswa), padahal tujuannya dosen
SELECT nomor_anggota, nama_anggota, jenis_anggota, status_anggota FROM anggota
WHERE status_anggota = 'Ditangguhkan' OR status_anggota = 'Nonaktif' AND jenis_anggota = 'Dosen';
-- E2 (BENAR): pakai kurung. Diharapkan: 0 baris
SELECT nomor_anggota, nama_anggota, jenis_anggota, status_anggota FROM anggota
WHERE (status_anggota = 'Ditangguhkan' OR status_anggota = 'Nonaktif') AND jenis_anggota = 'Dosen';
