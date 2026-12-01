-- Portofolio Amanah Jaya Land - MySQL / MariaDB
-- Pilih database aplikasi di phpMyAdmin, lalu impor file ini.
-- Tabel projects harus sudah tersedia dari migrasi / SQL database aplikasi.
-- Sumber: public/original-design/project-standalone.html (8 proyek).
-- Spesifikasi disimpan dalam description. Foto sumber hanya placeholder.
-- Entri 5-8 dan spesifikasi merupakan data contoh sesuai HTML sumber.
-- Slug yang sudah ada dilewati, sehingga impor ulang tidak menggandakan data.

SET NAMES utf8mb4;
START TRANSACTION;

-- Urutan dibalik karena website menampilkan ID terbaru terlebih dahulu.
INSERT INTO `projects`
    (`name`, `slug`, `summary`, `description`, `location`, `cover_image`, `is_published`, `created_at`, `updated_at`)
VALUES
(
    'Amanah Residence 8',
    'amanah-residence-8',
    'Rumah modern dengan tangga dan teras terbuka.',
    'Amanah Residence 8 di Garut adalah rumah modern dengan tangga dan teras terbuka. Dibangun oleh tim Amanah Jaya Land dari perencanaan desain hingga serah terima kunci, dengan struktur yang kokoh, tata ruang yang efisien, dan pencahayaan alami di setiap ruangan.
Tipe rumah: Tipe 65/110
Luas tanah: 110 m²
Luas bangunan: 65 m²
Kamar tidur: 3 kamar
Kamar mandi: 2 kamar
Selesai dibangun: 2026',
    'Garut', NULL, 1, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
),
(
    'Amanah Residence 7',
    'amanah-residence-7',
    'Desain minimalis berfasad abu-abu dan coklat.',
    'Amanah Residence 7 di Sumedang adalah desain minimalis berfasad abu-abu dan coklat. Dibangun oleh tim Amanah Jaya Land dari perencanaan desain hingga serah terima kunci, dengan struktur yang kokoh, tata ruang yang efisien, dan pencahayaan alami di setiap ruangan.
Tipe rumah: Tipe 48/96
Luas tanah: 96 m²
Luas bangunan: 48 m²
Kamar tidur: 2 kamar
Kamar mandi: 1 kamar
Selesai dibangun: 2025',
    'Sumedang', NULL, 1, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
),
(
    'Amanah Residence 6',
    'amanah-residence-6',
    'Deretan rumah dua lantai untuk keluarga.',
    'Amanah Residence 6 di Depok adalah deretan rumah dua lantai untuk keluarga. Dibangun oleh tim Amanah Jaya Land dari perencanaan desain hingga serah terima kunci, dengan struktur yang kokoh, tata ruang yang efisien, dan pencahayaan alami di setiap ruangan.
Tipe rumah: Tipe 90/96
Luas tanah: 96 m²
Luas bangunan: 90 m²
Kamar tidur: 4 kamar
Kamar mandi: 3 kamar
Selesai dibangun: 2025',
    'Depok', NULL, 1, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
),
(
    'Amanah Residence 5',
    'amanah-residence-5',
    'Hunian asri dengan teras luas dan taman depan.',
    'Amanah Residence 5 di Cimahi adalah hunian asri dengan teras luas dan taman depan. Dibangun oleh tim Amanah Jaya Land dari perencanaan desain hingga serah terima kunci, dengan struktur yang kokoh, tata ruang yang efisien, dan pencahayaan alami di setiap ruangan.
Tipe rumah: Tipe 50/100
Luas tanah: 100 m²
Luas bangunan: 50 m²
Kamar tidur: 2 kamar
Kamar mandi: 1 kamar
Selesai dibangun: 2025',
    'Cimahi', NULL, 1, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
),
(
    'Amanah Residence 4',
    'amanah-residence-4',
    'Fasad mewah dengan suasana asri.',
    'Amanah Residence 4 di Bogor adalah fasad mewah dengan suasana asri. Dibangun oleh tim Amanah Jaya Land dari perencanaan desain hingga serah terima kunci, dengan struktur yang kokoh, tata ruang yang efisien, dan pencahayaan alami di setiap ruangan.
Tipe rumah: Tipe 54/105
Luas tanah: 105 m²
Luas bangunan: 54 m²
Kamar tidur: 2 kamar
Kamar mandi: 1 kamar
Selesai dibangun: 2023',
    'Bogor', NULL, 1, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
),
(
    'Amanah Residence 3',
    'amanah-residence-3',
    'Rumah premium bernilai investasi tinggi.',
    'Amanah Residence 3 di Malang adalah rumah premium bernilai investasi tinggi. Dibangun oleh tim Amanah Jaya Land dari perencanaan desain hingga serah terima kunci, dengan struktur yang kokoh, tata ruang yang efisien, dan pencahayaan alami di setiap ruangan.
Tipe rumah: Tipe 60/120
Luas tanah: 120 m²
Luas bangunan: 60 m²
Kamar tidur: 3 kamar
Kamar mandi: 2 kamar
Selesai dibangun: 2024',
    'Malang', NULL, 1, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
),
(
    'Amanah Residence 2',
    'amanah-residence-2',
    'Desain compact dengan kenyamanan maksimal.',
    'Amanah Residence 2 di Bekasi adalah desain compact dengan kenyamanan maksimal. Dibangun oleh tim Amanah Jaya Land dari perencanaan desain hingga serah terima kunci, dengan struktur yang kokoh, tata ruang yang efisien, dan pencahayaan alami di setiap ruangan.
Tipe rumah: Tipe 70/84
Luas tanah: 84 m²
Luas bangunan: 70 m²
Kamar tidur: 3 kamar
Kamar mandi: 2 kamar
Selesai dibangun: 2023',
    'Bekasi', NULL, 1, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
),
(
    'Amanah Residence 1',
    'amanah-residence-1',
    'Hunian modern elegan untuk keluarga muda.',
    'Amanah Residence 1 di Bandung adalah hunian modern elegan untuk keluarga muda. Dibangun oleh tim Amanah Jaya Land dari perencanaan desain hingga serah terima kunci, dengan struktur yang kokoh, tata ruang yang efisien, dan pencahayaan alami di setiap ruangan.
Tipe rumah: Tipe 45/90
Luas tanah: 90 m²
Luas bangunan: 45 m²
Kamar tidur: 2 kamar
Kamar mandi: 1 kamar
Selesai dibangun: 2024',
    'Bandung', NULL, 1, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
)
ON DUPLICATE KEY UPDATE `slug` = `projects`.`slug`;

COMMIT;
