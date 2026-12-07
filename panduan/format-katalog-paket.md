# Format Katalog Paket — Installer VieUnicorn

Installer membaca `katalog/katalog-paket.tsv` dari repositori ini. Semua unduhan paket wajib berasal dari Unduhan Universe; installer tidak menerima tautan unduhan ke repositori luar.

## Kolom wajib

Urutan kolom tidak boleh diubah:

```text
id  versi  kategori  target  benua  negara  bahasa  ragam  url  sha256  ukuran_byte  lisensi  bahasa_pengguna  bahasa_program  status
```

Berkas sebenarnya dipisahkan dengan tab, bukan spasi.

| Kolom | Aturan |
|---|---|
| `id` | Unik, hanya huruf, angka, titik, garis bawah, dan tanda hubung |
| `versi` | Versi paket yang diterbitkan |
| `kategori` | `bibit`, `pustaka`, atau `dest` |
| `target` | `*` untuk Bibit/Pustaka lintas arsitektur; target eksplisit untuk paket khusus perangkat |
| `benua` / `negara` | Filter wilayah; negara memakai kode ISO dua huruf, `*` atau kosong berarti umum |
| `bahasa` | Salah satu nama folder bahasa, atau `*` untuk paket yang tidak terkait bahasa |
| `ragam` | `baku`, `gaul`, atau `*` |
| `url` | Jalur relatif dari akar repositori ini; tidak boleh berupa URL eksternal atau mengandung `..` |
| `sha256` | SHA-256 64 digit heksadesimal dari berkas yang diterbitkan |
| `ukuran_byte` | Ukuran berkas persis dalam byte, lebih besar dari nol |
| `lisensi` | Identitas atau rujukan lisensi paket yang sebenarnya |
| `bahasa_pengguna` / `bahasa_program` | Metadata bahasa pengguna dan bahasa pemrograman paket |
| `status` | `tersedia`, `rilis`, atau `siap-unduh` setelah aset benar-benar ada |

## Lokasi paket

Bibit dan Pustaka bahasa memakai struktur berikut:

```text
Indonesia/bibit/baku/<arsip>.zip
Indonesia/bibit/gaul/<arsip>.zip
Indonesia/pustaka/baku/<arsip>.zip
Indonesia/pustaka/gaul/<arsip>.zip
```

Paket tujuan perangkat (`dest`) harus sesuai target yang dideteksi. Jalur distribusi yang sudah disiapkan:

```text
dist/alldevice/android/termux/aarch64/android-termux-aarch64/
dist/alldevice/android/natif/aarch64/android-native-aarch64/
dist/alldevice/linux/x86_64/linux-x86_64/
```

Paket `dest` tidak boleh memakai target `*`. Paket Bibit/Pustaka boleh lintas arsitektur (`*`) jika isi arsip memang tidak berisi kode native khusus perangkat.

## Penerbitan dan pemeriksaan

1. Letakkan arsip asli pada jalur yang sesuai.
2. Hitung ukuran dengan `wc -c` dan hash dengan `sha256sum`.
3. Tambahkan satu baris katalog untuk kombinasi target, wilayah, bahasa, dan ragam yang benar-benar didukung.
4. Pastikan lisensi paket tercantum dan tidak diganti dengan lisensi repositori.
5. Jalankan `bash pengujian/uji-katalog.sh` dari akar repositori.
6. Ubah status menjadi `tersedia` hanya setelah berkas ada dan semua pemeriksaan lulus.

Katalog saat ini sengaja belum memuat baris paket karena direktori bahasa dan target masih berupa penanda `.gitkeep`. Jangan membuat baris rilis untuk berkas yang belum tersedia. Installer akan menampilkan status `[belum tersedia]` dan berhenti tanpa memasang paket palsu.
