# Proyek Akhir ERP TMI6257 — Kelompok 3 DNA Kreasiindo

README ini merangkum dasar studi kasus, rancangan simulasi, dan status implementasi proyek ERP Kelompok 3. **Data wawancara** menggambarkan informasi yang dilaporkan tentang perusahaan. **Usulan simulasi** adalah keputusan kerja tim untuk membuat alur ERP dapat diuji; usulan tersebut bukan klaim tentang transaksi atau kondisi aktual DNA Kreasiindo. Status Odoo dan analitik hanya dinyatakan selesai setelah ada bukti dari sistem.

## 1 Profil dan masalah bisnis

DNA Kreasiindo merupakan usaha kerajinan kayu dalam studi kasus proyek. Berdasarkan ringkasan wawancara semester sebelumnya dan bahan yang telah dibahas:

- Bahan baku utama adalah kayu jati Belanda yang berasal dari pallet bekas packing.
- Pemasok utama disebut berada di Karawang dan pemasok cadangan di Tangerang. Nama badan usaha tidak tercatat dalam bahan yang tersedia.
- Pembelian kayu disebut sekitar 20 pack pada kondisi normal dan 50 pack saat ramai. Isi/volume satu pack belum diketahui.
- Produksi rata-rata yang dilaporkan sekitar 500 pcs per bulan.
- Pasar mencakup dalam negeri dan luar negeri. Singapura dan Malaysia disebut sebagai pasar luar negeri melalui Shopee.
- Produk yang dibahas: Rak Toples Kayu, Rak Meja Kayu, Rak Multifungsi, Kotak Jimpitan Kayu, dan Nomor Meja Kayu Custom.

**Masalah yang dimodelkan dalam proyek:** informasi pembelian dalam pack belum langsung dapat dibandingkan dengan kebutuhan kayu dalam proses produksi; stok bahan, barang dalam proses, produk jadi, dan pesanan penjualan perlu ditelusuri dalam satu alur. Sistem simulasi ditujukan untuk menghubungkan pembelian, persediaan, manufaktur, dan penjualan serta menyediakan ringkasan analitik. Ini adalah fokus pemodelan proyek, bukan diagnosis terukur atas seluruh operasi perusahaan.

**Batas bukti:** sumber yang tersedia berupa ringkasan wawancara semester sebelumnya dan pembahasan studi kasus. Tidak ada observasi baru, data historis rinci, maupun pengukuran waktu dan material aktual yang disertakan.

## 2 Master data dan BoM

### Master data yang digunakan untuk simulasi

| Jenis | Kode dan nama | Status/keterangan |
|---|---|---|
| Bahan baku | `RM-001` — Kayu Jati Belanda Pallet | Jenis bahan dari wawancara. Satuan beli perusahaan disebut pack; konversi ke volume untuk BoM belum dikonfirmasi. |
| Bahan penolong | `BP-001` Lem Kayu; `BP-002` Sekrup Kayu; `BP-003` Amplas Kayu; `BP-004` Bahan Finishing Kayu | Usulan komponen simulasi yang perlu diverifikasi terhadap proses aktual; jangan diklaim sebagai bahan yang dikonfirmasi wawancara. |
| Produk jadi | `FG-001` Rak Toples Kayu; `FG-002` Rak Meja Kayu; `FG-003` Rak Multifungsi; `FG-004` Kotak Jimpitan Kayu; `FG-005` Nomor Meja Kayu Custom | Daftar produk studi kasus/tim. Satuan pencatatan simulasi: unit. |
| Pemasok | `SUP-001` Pemasok Karawang; `SUP-002` Pemasok Tangerang | Label sementara berdasar lokasi yang disebut. Karawang adalah pemasok utama dan Tangerang pemasok cadangan menurut ringkasan wawancara; nama legal pemasok belum tersedia. |
| Pelanggan | `CUS-001` Pelanggan Domestik; `CUS-002` Pelanggan Ekspor | Mitra simulasi untuk mewakili dua segmen pasar, bukan identitas pelanggan aktual. Negara ekspor dapat dipilih Singapura untuk satu skenario karena Singapura disebut dalam ringkasan pasar. |

### BoM untuk demonstrasi

Dua produk dipilih untuk BoM agar lingkup manufaktur tetap terkelola dan sesuai kebutuhan minimum proyek yang tercatat dalam ringkasan tugas. Dimensi berikut merupakan **usulan teknis sementara** untuk simulasi; bukan hasil pengukuran produk aktual. Ukuran alas Rak Toples 280 × 95 mm pernah disebut sebagai acuan katalog, sedangkan komponen lain adalah rancangan tim.

| Produk | Komponen per satu unit (rancangan) | Volume geometris kayu per unit |
|---|---|---:|
| `FG-001` Rak Toples Kayu | Alas 280×95×10 mm (1); sisi panjang 280×60×10 mm (2); sisi pendek 95×60×10 mm (2); tiang pegangan 20×20×220 mm (2); palang 240×20×20 mm (1) | 0,000988 m³ |
| `FG-005` Nomor Meja Kayu Custom | Alas bawah 120×50×20 mm (1); papan nomor 150×50×10 mm (1); penyangga segitiga siku-siku 40×30×10 mm (2) | 0,000207 m³ |

Angka volume adalah hasil geometri komponen rancangan per unit. Angka belum mencakup kehilangan saat pemotongan, penyerutan, atau pengamplasan. BoM Nomor Meja memakai satu ukuran standar agar dapat disimulasikan; variasi ukuran pesanan custom belum dimodelkan. Lem, sekrup, amplas, dan finishing belum diberi kuantitas BoM karena takaran aktual belum tersedia.

**Keputusan satuan untuk simulasi:** BoM memakai m³ agar kebutuhan kayu bisa dihitung dari dimensi. Sebelum PO dapat mengalir ke MO secara konsisten, tim harus menetapkan isi pack berdasarkan pengukuran atau memakai konversi simulasi yang dinyatakan terbuka. Jika harus memakai asumsi sementara, gunakan **1 pack = 0,05 m³** hanya sebagai parameter demonstrasi, beri label asumsi di master data, dan ganti dengan hasil ukur sebelum menyimpulkan efisiensi atau biaya aktual. Jangan menyajikan konversi ini sebagai fakta perusahaan.

Operasi manufaktur yang diusulkan: pemotongan → penyerutan → perakitan → pengamplasan → finishing. Waktu baku tiap operasi belum diketahui dan tidak diperlukan untuk klaim kapasitas aktual.

## 3 Siklus yang diimplementasikan

Alur yang telah dicoba di Odoo adalah pembelian dan penerimaan bahan, manufaktur dua produk, lalu penjualan dan pengiriman. Status berikut berdasarkan nomor dokumen serta tampilan status Odoo yang telah didokumentasikan.

| Proses | Dokumen dan hasil |
|---|---|
| Pembelian | P00007 Rp135.668,64; P00008 Rp166.500,00; P00009 Rp154.210,71. Total pembelian pada daftar RFQ/order: Rp456.379,35. |
| Penerimaan | Penerimaan P00009, dokumen DNA/IN/00003, selesai. Barang yang terlihat pada penerimaan: Lem Kayu, Amplas Kayu, dan Bahan Finishing Kayu. |
| Manufaktur | DNA/MO/00003 — Rak Toples Kayu, 1 unit, selesai; DNA/MO/00004 — Nomor Meja Kayu Custom, 1 unit, selesai. |
| Penjualan domestik | S00007 — Rak Toples Kayu, 1 unit; pengiriman DNA/OUT/00002 selesai. |
| Penjualan ekspor simulasi | S00008 — Nomor Meja Kayu Custom, 1 unit untuk Pelanggan Ekspor; pengiriman DNA/OUT/00003 selesai. |

Angka dalam Odoo merupakan data uji untuk demonstrasi, bukan catatan transaksi aktual perusahaan. Nilai penjualan November pada analisis Odoo sekitar Rp209.790 dan mencakup transaksi selain dua SO yang dicantumkan di atas. Pajak 12% pada skenario ekspor hanya konfigurasi simulasi dan belum diverifikasi sebagai perlakuan pajak ekspor yang berlaku.

## 4 Analitik dan dashboard

Empat VIEW dibuat pada schema lapor dan skripnya tersedia di sql/lapor_views.sql.

| VIEW | Isi ringkasan |
|---|---|
| lapor.v_pembelian_pemasok | Nilai pembelian per pemasok. |
| lapor.v_penjualan_bulanan | Nilai penjualan per bulan. |
| lapor.v_stok | Saldo stok per produk/lokasi. |
| lapor.v_nilai_persediaan | Nilai persediaan untuk perusahaan DNA Kreasindo. |

Workbook excel/Dashboard_DNA_Kreasindo_Modul14.xlsx memuat ringkasan pembelian, penjualan, dan nilai persediaan, termasuk grafik pembelian per pemasok dan penjualan per bulan. Pada hasil yang dicatat, total pembelian Rp456.379,35, penjualan November sekitar Rp209.790, dan nilai persediaan Rp374.568,43.

Koneksi Excel menggunakan Power Query ke PostgreSQL lokal 127.0.0.1:5432, database dna_kreasindo. Untuk memperbarui data, buka workbook lalu pilih Data → Refresh Semua saat database tersedia. Screenshot dashboard setelah refresh menunjukkan keempat kueri berhasil dimuat tanpa ikon peringatan.

**Validasi backup dan VIEW:** dump PostgreSQL `dna_kreasindo.backup` telah dipulihkan ke database uji `dna_kreasindo_uji_restore`. Pemeriksaan pada database hasil pemulihan menemukan empat VIEW dengan jumlah baris: `v_nilai_persediaan` (1), `v_pembelian_pemasok` (2), `v_penjualan_bulanan` (1), dan `v_stok` (7). Bukti terminal tersedia di Screenshot/14_Uji_Restore_dan_Hasil_View.png.

## 5 Struktur berkas dan cara menjalankan ulang

Isi repositori disusun menurut jenis berkas agar mudah dicari:

| Folder/berkas | Isi |
|---|---|
| database/ | Dump PostgreSQL dna_kreasindo.backup yang sudah diuji pemulihannya. |
| sql/ | Definisi empat VIEW dalam schema lapor. |
| excel/ | Workbook dashboard yang memakai Power Query. |
| presentasi/ | Slide presentasi proyek. |
| Screenshot/ | 14 bukti proses Odoo, dashboard, analisis, dan pemulihan. |
| docs/ | Petunjuk, logbook, validasi, status pengumpulan, serta panduan langkah demi langkah. |
| README.md | Ringkasan proyek, isi repo, cara menjalankan ulang, dan catatan batas simulasi. |

### Menjalankan ulang dashboard

1. Pasang dan jalankan PostgreSQL serta Odoo pada komputer yang akan dipakai.
2. Pulihkan database/dna_kreasindo.backup ke database baru/kosong menggunakan PostgreSQL 17 atau versi yang kompatibel. Jangan pulihkan ke database utama yang sudah berisi data.
3. Jika VIEW belum ada, jalankan sql/lapor_views.sql pada database tersebut. Periksa filter perusahaan di dalam skrip; v_nilai_persediaan saat ini memakai company_id = 2, sehingga ID itu mungkin perlu disesuaikan pada database lain.
4. Buka excel/Dashboard_DNA_Kreasindo_Modul14.xlsx, perbarui koneksi Power Query bila alamat/database berbeda, lalu pilih Data → Refresh Semua.
5. Untuk mengulang alur operasional di Odoo, buka Odoo dan gunakan petunjuk di docs/Petunjuk_Proyek_Modul14.txt.

Password PostgreSQL, akun Odoo, dan kredensial lain tidak disimpan di repositori. Masukkan kredensial hanya pada prompt aplikasi. Dump .backup berisi database PostgreSQL, tetapi tidak menyertakan filestore Odoo. Arsip ZIP Odoo lama tidak disertakan karena waktu pembuatannya lebih awal daripada bukti transaksi akhir.
## 6 Pembagian peran dan tautan Contributors

Nama anggota, tanggung jawab masing-masing, dan tautan profil/repositori belum tersedia dalam berkas yang diperiksa. Lengkapi bagian ini dengan informasi kelompok yang benar; jangan mengisi nama atau tautan berdasarkan perkiraan.

## 7 Batas sistem dan rencana pengembangan

**Batas dan catatan interpretasi**

- Odoo dijalankan dalam database uji yang disterilkan; notifikasi/email tidak dikirim.
- Data vendor, pelanggan, harga, dan transaksi yang digunakan merupakan data demonstrasi.
- Daftar master produk studi kasus lebih luas daripada cakupan manufaktur; BoM yang dicoba mencakup Rak Toples Kayu dan Nomor Meja Kayu Custom.
- Satuan teknis rancangan kayu dalam README awal menggunakan m³, sedangkan BoM di Odoo menampilkan satuan seperti L, kg, m, dan unit. Konversi dan takaran perlu dicocokkan sebelum menarik kesimpulan tentang pemakaian material atau biaya aktual.
- Isi satu pack kayu, susut produksi, waktu proses, dan takaran aktual bahan penolong belum diverifikasi melalui pengukuran perusahaan.
- Nilai persediaan dan metrik laporan berasal dari lapisan valuasi/database uji. Angka tersebut tidak boleh disamakan dengan nilai persediaan aktual tanpa rekonsiliasi.
- Skenario Pelanggan Ekspor dan pajak 12% adalah simulasi; bukan konfirmasi pelanggan, pengiriman internasional, atau aturan pajak aktual.

**Rencana pengembangan**

1. Lengkapi identitas anggota, pembagian peran, dan URL repositori bila diminta dalam format pengumpulan.
2. Lengkapi logbook kelompok dengan kegiatan, tanggal, dan anggota yang benar-benar terlibat.
3. Verifikasi satuan dan parameter BoM bersama data studi kasus sebelum membuat klaim efisiensi atau biaya.
4. Catat masukan penguji dan tindak lanjut setelah presentasi.

## 8 Masukan penguji

Diisi setelah presentasi.

| Tanggal/sesi | Masukan penguji | Tindak lanjut tim | Bukti/status |
|---|---|---|---|
| [Diisi setelah presentasi] | [Diisi setelah presentasi] | [Diisi setelah presentasi] | [Diisi setelah presentasi] |



