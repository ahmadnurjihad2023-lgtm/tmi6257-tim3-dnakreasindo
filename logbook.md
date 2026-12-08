
# LOGBOOK PROJECT AKHIR
# IMPLEMENTASI ENTERPRISE RESOURCE PLANNING (ERP)
## Studi Kasus: DNA Kreasindo

---

## IDENTITAS PROJECT

| Keterangan | Informasi |
|---|---|
| Mata Kuliah | TMI6257 - Enterprise Resource Planning |
| Kelompok | 3 |
| Studi Kasus | DNA Kreasindo |
| Software ERP | Odoo 18 |
| Database | PostgreSQL 17 |
| Pengolahan Data | Microsoft Excel dan Power Query |
| Periode | 17 November–2 Desember 2026 |

---

## A. DESKRIPSI PROJECT

Project akhir ini membahas implementasi Enterprise Resource Planning (ERP) pada perusahaan manufaktur DNA Kreasindo yang memproduksi berbagai produk berbahan kayu jati Belanda dari pallet bekas.

Implementasi dilakukan menggunakan Odoo 18 dengan empat modul utama, yaitu Purchase, Inventory, Manufacturing, dan Sales. Data transaksi selanjutnya diolah menggunakan PostgreSQL 17 melalui SQL Views dan dihubungkan ke Microsoft Excel menggunakan Power Query untuk menghasilkan dashboard pembelian, penjualan, dan persediaan.

## B. TUJUAN PROJECT

1. Memahami kondisi dan proses bisnis DNA Kreasindo.
2. Mengidentifikasi kebutuhan data untuk implementasi ERP.
3. Menyusun master data bahan baku, produk, pemasok, dan pelanggan.
4. Membuat cutting list dan Bill of Materials (BoM).
5. Menerapkan modul Purchase, Inventory, Manufacturing, dan Sales.
6. Mengintegrasikan proses pembelian hingga penjualan.
7. Mengolah data transaksi menggunakan PostgreSQL 17.
8. Membuat SQL Views dan dashboard Excel melalui Power Query.
9. Melakukan pengujian backup dan restore database.

## C. PROFIL PERUSAHAAN

| Parameter | Keterangan |
|---|---|
| Nama | DNA Kreasindo |
| Tahun Berdiri | 2020 |
| Bidang Usaha | Manufaktur produk kayu |
| Bahan Baku | Kayu jati Belanda dari pallet bekas |
| Tenaga Kerja | 4 orang |
| Pemasok | 2 pemasok |
| Produksi Rata-rata | ±500 pcs/bulan |
| Pembelian Normal | 20 pack/pesanan |
| Frekuensi Pembelian | 2–3 kali/minggu |

Produk prioritas implementasi Manufacturing adalah Rak Toples Kayu dan Nomor Meja Kayu Custom.

---

## D. LOGBOOK KEGIATAN PROJECT

### MINGGU KE-1 (17–23 November 2026)

**Fokus: Persiapan dan penyusunan data ERP.**

| No. | Tanggal | Kegiatan | Hasil |
|---|---|---|---|
| 1 | 17 November | Mempelajari studi kasus dan profil perusahaan. | Memahami kondisi perusahaan, produk, bahan baku, dan aktivitas bisnis. |
| 2 | 17 November | Mengidentifikasi proses bisnis perusahaan. | Memperoleh alur pembelian, persediaan, produksi, dan penjualan. |
| 3 | 18 November | Mengumpulkan parameter dasar perusahaan. | Data tenaga kerja, kapasitas produksi, dan frekuensi pembelian. |
| 4 | 18 November | Mengidentifikasi produk prioritas. | Menentukan Rak Toples Kayu dan Nomor Meja Kayu Custom. |
| 5 | 19 November | Mengumpulkan dan mengukur data produk. | Mendapatkan spesifikasi bahan, ukuran, komponen, waktu produksi, dan harga. |
| 6 | 20 November | Menyusun master data ERP. | Master bahan baku, produk jadi, pemasok, dan pelanggan. |
| 7 | 23 November | Menyusun cutting list. | Cutting list kedua produk prioritas. |
| 8 | 23 November | Menyusun Bill of Materials (BoM). | BoM sebagai dasar kebutuhan material produksi. |

**Hasil Master Data:**

- Bahan baku: RM-001 Kayu Jati Belanda Pallet.
- Pemasok: SUP-001 Pemasok Karawang dan SUP-002 Pemasok Tangerang.
- Produk jadi: FG-001 sampai FG-005.
- Pelanggan: CUS-001 Pelanggan Domestik dan CUS-002 Pelanggan Ekspor.

**Evaluasi Minggu Pertama:**

Memahami proses bisnis perusahaan serta pentingnya master data, cutting list, dan BoM sebagai dasar penerapan sistem ERP.

### MINGGU KE-2 (24 November–2 Desember 2026)

**Fokus: Implementasi Odoo 18, pengolahan database, dan pembuatan dashboard.**

| No. | Tanggal | Kegiatan | Hasil |
|---|---|---|---|
| 9 | 24 November | Konfigurasi master data Odoo 18. | Data bahan baku, produk, pemasok, dan pelanggan berhasil dimasukkan. |
| 10 | 24 November | Implementasi Purchase. | Berhasil membuat tiga Purchase Order. |
| 11 | 25 November | Implementasi Inventory. | Penerimaan dan pencatatan persediaan berhasil dilakukan. |
| 12 | 25 November | Implementasi Manufacturing. | Dua Manufacturing Order berhasil diselesaikan. |
| 13 | 26 November | Implementasi Sales. | Simulasi penjualan domestik dan ekspor berhasil dilakukan. |
| 14 | 26 November | Integrasi antarmodul ERP. | Alur pembelian hingga pengiriman berhasil disimulasikan. |
| 15 | 27 November | Pengolahan data PostgreSQL 17. | Berhasil menyusun empat SQL Views. |
| 16 | 30 November | Integrasi SQL Views dengan Excel Power Query. | Data berhasil dimuat dan diperbarui melalui Power Query. |
| 17 | 1 Desember | Pembuatan dashboard Excel. | Dashboard pembelian, penjualan, dan persediaan berhasil dibuat. |
| 18 | 2 Desember | Pengujian backup dan restore database. | Database berhasil dipulihkan dan SQL Views dapat dibaca kembali. |
| 19 | 2 Desember | Evaluasi dan dokumentasi project. | Seluruh hasil implementasi diperiksa dan didokumentasikan. |

### 1. Hasil Implementasi Purchase

Berhasil membuat tiga Purchase Order dengan rincian:

| Nomor PO | Pemasok | Total |
|---|---|---:|
| P00007 | Mitra10 Yogyakarta | Rp135.668,64 |
| P00008 | MSM Pallet | Rp166.500,00 |
| P00009 | Mitra10 Yogyakarta | Rp154.210,71 |
| **Total** | | **Rp456.379,35** |

### 2. Hasil Implementasi Inventory

Penerimaan bahan baku berhasil dilakukan melalui dokumen `DNA/IN/00003`. Persediaan yang dikelola meliputi kayu jati Belanda, lem kayu, sekrup, amplas, dan bahan finishing.

### 3. Hasil Implementasi Manufacturing

Dua produk berhasil diproduksi berdasarkan BoM:

- `DNA/MO/00003`: Rak Toples Kayu sebanyak 1 unit, status selesai.
- `DNA/MO/00004`: Nomor Meja Kayu Custom sebanyak 1 unit, status selesai.

### 4. Hasil Implementasi Sales

Simulasi penjualan dan pengiriman berhasil dilakukan:

- `DNA/OUT/00002`: Pengiriman domestik Rak Toples Kayu sebanyak 1 unit.
- `DNA/OUT/00003`: Simulasi ekspor Nomor Meja Kayu Custom sebanyak 1 unit ke Singapura.

Kedua dokumen pengiriman berstatus selesai.

### 5. Hasil Integrasi Database

Pengolahan data menggunakan PostgreSQL 17 menghasilkan empat SQL Views:

1. `lapor.v_pembelian_pemasok`
2. `lapor.v_stok`
3. `lapor.v_penjualan_bulanan`
4. `lapor.v_nilai_persediaan`

Keempat data tersebut berhasil dihubungkan dengan Microsoft Excel menggunakan Power Query.

### 6. Hasil Dashboard Excel

| Indikator | Nilai |
|---|---:|
| Total Pembelian | Rp456.379,35 |
| Total Penjualan | Rp209.790,00 |
| Nilai Persediaan | Rp374.568,43 |

Dashboard juga menyajikan pembelian berdasarkan pemasok dan penjualan berdasarkan periode bulanan.

### 7. Pengujian Backup dan Restore

Pengujian dilakukan menggunakan file `dna_kreasindo.backup` dan database tujuan `dna_kreasindo_uji_restore`. Hasilnya, empat SQL Views berhasil dibaca kembali setelah proses restore.

| SQL Views | Jumlah Baris |
|---|---:|
| v_nilai_persediaan | 1 |
| v_pembelian_pemasok | 2 |
| v_penjualan_bulanan | 1 |
| v_stok | 7 |

**Evaluasi Minggu Kedua:**

Memahami penerapan dan integrasi modul ERP, pengolahan data menggunakan PostgreSQL, pembuatan dashboard melalui Power Query, serta pentingnya backup dan restore untuk menjaga ketersediaan database.

---

## E. RINGKASAN HASIL PROJECT

| Aspek | Hasil |
|---|---|
| Software ERP | Odoo 18 |
| Modul | Purchase, Inventory, Manufacturing, Sales |
| Purchase Order | 3 transaksi |
| Manufacturing Order | 2 transaksi selesai |
| Pengiriman | 2 transaksi selesai |
| SQL Views | 4 views |
| Dashboard | Berhasil dibuat |
| Backup dan Restore | Berhasil diuji |

## F. CATATAN PERKEMBANGAN PROJECT

Seluruh 19 tahapan project telah diselesaikan, mulai dari analisis perusahaan, penyusunan master data, implementasi empat modul Odoo, integrasi database, pembuatan dashboard, hingga pengujian backup dan restore.

## G. EVALUASI AKHIR PROJECT

Implementasi ERP pada DNA Kreasindo berhasil dilakukan menggunakan Odoo 18. Keempat modul utama telah diintegrasikan melalui simulasi transaksi pembelian bahan baku, penerimaan persediaan, proses produksi, penjualan, hingga pengiriman produk.

Data transaksi berhasil diolah menggunakan PostgreSQL 17 melalui empat SQL Views dan dihubungkan dengan Excel Power Query untuk menghasilkan dashboard pembelian, penjualan, dan persediaan. Pengujian backup dan restore juga berhasil dilakukan dengan memastikan seluruh SQL Views dapat diakses kembali.

Melalui project ini, saya memperoleh pemahaman mengenai penerapan ERP dalam mengintegrasikan aktivitas perusahaan serta pemanfaatan data transaksi sebagai informasi pendukung pemantauan operasional.

## H. KESIMPULAN

Implementasi ERP pada DNA Kreasindo berhasil dilakukan melalui Odoo 18 dengan empat modul utama, yaitu Purchase, Inventory, Manufacturing, dan Sales. Master data, cutting list, serta BoM berhasil disusun sebagai dasar transaksi dan produksi.

Seluruh simulasi transaksi berhasil dijalankan. Data juga berhasil diolah menggunakan PostgreSQL 17, diintegrasikan dengan Excel Power Query, dan disajikan dalam dashboard. Pengujian backup dan restore menunjukkan bahwa database dapat dipulihkan serta SQL Views dapat diakses kembali.

Secara keseluruhan, project ini memberikan pemahaman mengenai integrasi proses bisnis perusahaan melalui sistem ERP dan pemanfaatan data untuk mendukung pengelolaan operasional.
