-- ======================================================================
-- p07_kueri_25430029.sql | Milestone Proyek 7 | Perpustakaan Kampus
-- Nama: Hamid Indra Nugroho  NIM: 25430029  Kelas: B
-- Database: perpus_029  (jalankan: USE perpus_029;)
-- Aturan: tiap kueri satu tabel. Ganti KI-?? dengan kode KI dari Pertemuan 2.
-- Tulis ulang "Diharapkan" dengan kata-katamu SEBELUM menjalankan kueri.
-- Angka "Diharapkan" dihitung dari p06_data_25430029.sql. Kueri M06 dan M09
-- bergantung pada tanggal hari ini (CURDATE) dan dihitung untuk 16 Des 2026.
-- ======================================================================

-- M01 | KI-?? | Anggota mana yang tidak sedang berstatus Aktif?
-- Diharapkan: 2 baris, Gita Savitri (Ditangguhkan) dan Hendra Kusuma (Nonaktif).
SELECT nomor_anggota, nama_anggota, status_anggota
FROM anggota
WHERE status_anggota IN ('Ditangguhkan', 'Nonaktif')
ORDER BY nomor_anggota;

-- M02 | KI-?? | Eksemplar apa yang bisa dipinjam sekarang (tersedia dan kondisi baik)?
-- Diharapkan: 15 baris, semuanya Tersedia dan Baik, urut lokasi rak.
SELECT no_eksemplar, lokasi_rak_eksemplar, kondisi_eksemplar, status_eksemplar
FROM eksemplar
WHERE status_eksemplar = 'Tersedia' AND kondisi_eksemplar = 'Baik'
ORDER BY lokasi_rak_eksemplar;

-- M03 | KI-?? | Peminjaman apa saja yang terjadi pada Oktober 2026?
-- Diharapkan: 9 baris (PJM-2610-0001 s.d. PJM-2610-0009), urut tanggal pinjam.
SELECT nomor_peminjaman, tanggal_pinjam_peminjaman, status_peminjaman
FROM peminjaman
WHERE tanggal_pinjam_peminjaman BETWEEN '2026-10-01' AND '2026-10-31'
ORDER BY tanggal_pinjam_peminjaman;

-- M04 | KI-?? | Anggota mana yang tidak punya NIM (bukan mahasiswa)?
-- Diharapkan: 2 baris, Indah Permatasari, M.Kom. dan Joko Santoso, M.T. (dosen, NIDN terisi).
SELECT nomor_anggota, nama_anggota, nidn_anggota
FROM anggota
WHERE nim_anggota IS NULL;

-- M05 | KI-?? | Buku apa yang judulnya berkaitan dengan "data"?
-- Diharapkan: 2 baris, Basis Data Relasional dan Struktur Data.
SELECT kode_buku, judul_buku, tahun_terbit_buku
FROM buku
WHERE judul_buku LIKE '%data%'
ORDER BY judul_buku;

-- M06 | KI-?? | Peminjaman yang masih berjalan: terlambat atau belum jatuh tempo?
-- Diharapkan (16 Des 2026): 4 baris. PJM-2611-0003 terlambat 30 hari, PJM-2611-0007
-- terlambat 16 hari, PJM-2611-0008 terlambat 14 hari, PJM-2612-0001 belum jatuh tempo.
SELECT nomor_peminjaman, tanggal_jatuh_tempo_peminjaman,
       DATEDIFF(CURDATE(), tanggal_jatuh_tempo_peminjaman) AS selisih_hari,
       IF(DATEDIFF(CURDATE(), tanggal_jatuh_tempo_peminjaman) > 0, 'Terlambat', 'Belum jatuh tempo') AS keterangan
FROM peminjaman
WHERE status_peminjaman = 'Berjalan'
ORDER BY tanggal_jatuh_tempo_peminjaman;

-- M07 | KI-?? | Tiga denda terbesar yang pernah ditetapkan
-- Diharapkan: 3 baris: SK-2610-006 Rp15.000, SK-2610-003 Rp12.000, SK-2610-004 Rp9.000.
SELECT nomor_sanksi, CONCAT('Rp', FORMAT(nominal_sanksi, 0, 'id_ID')) AS denda, tanggal_sanksi
FROM sanksi
WHERE jenis_sanksi = 'Denda'
ORDER BY nominal_sanksi DESC
LIMIT 3;

-- M08 | KI-?? | Ada kategori buku apa saja di perpustakaan?
-- Diharapkan: 2 baris, Komputer dan Matematika, tanpa duplikat.
SELECT DISTINCT kategori_buku AS kategori
FROM buku
ORDER BY kategori;

-- M09 | KI-?? | Daftar anggota dengan identitas dan keterangan hak pinjam yang mudah dibaca
-- Diharapkan: 10 baris, identitas = NIM (mahasiswa) atau NIDN (dosen); Aktif = Boleh meminjam.
SELECT CONCAT(nama_anggota, ' (', nomor_anggota, ')') AS anggota,
       IFNULL(nim_anggota, nidn_anggota) AS identitas,
       CASE status_anggota WHEN 'Aktif' THEN 'Boleh meminjam'
                           WHEN 'Ditangguhkan' THEN 'Ditahan'
                           ELSE 'Tidak aktif' END AS keterangan
FROM anggota
ORDER BY nomor_anggota;

-- M10 | KI-?? | Baris detail peminjaman mana yang bukunya belum dikembalikan?
-- Diharapkan: 8 baris dengan tanggal_kembali kosong (NULL). Catatan: satu baris milik
-- peminjaman berstatus Dibatalkan (id_peminjaman 6), perhatikan saat menganalisis.
SELECT id_peminjaman, id_eksemplar
FROM detail_peminjaman
WHERE tanggal_kembali_detail_peminjaman IS NULL
ORDER BY id_peminjaman, id_eksemplar;
