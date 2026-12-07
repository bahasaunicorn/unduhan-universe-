# Unduhan Universe

Repositori ini hanya untuk mengunduh rilis resmi. Bukan tempat pengembangan atau kontribusi.

**Dilarang melakukan fork, mengubah isi repositori, mengunggah ulang, atau mengirim kontribusi langsung ke sini.**

Pengembangan dan kontribusi hanya melalui [repositori pusat Unicorn](https://github.com/rasyaatdia/unicorn).

## 12 Bahasa

1. Indonesia
2. Inggris
3. Thailand
4. Mandarin
5. Spanyol
6. Arab
7. Prancis
8. Jepang
9. Korea
10. Portugis
11. Jerman
12. Rusia

## Struktur Repositori

Setiap bahasa memiliki Bibit dan Pustaka sendiri. Keduanya dipisahkan menjadi ragam baku dan ragam gaul.

```text
.
├── Indonesia/
│   ├── bibit/{baku,gaul}/
│   └── pustaka/{baku,gaul}/
├── Inggris/ ...
├── Thailand/ ...
├── Mandarin/ ...
├── Spanyol/ ...
├── Arab/ ...
├── Prancis/ ...
├── Jepang/ ...
├── Korea/ ...
├── Portugis/ ...
├── Jerman/ ...
├── Rusia/ ...
├── dist/alldevice/
├── katalog/
├── panduan/
├── pengujian/
└── LISENSI-*.md
```

## Katalog unduhan

Installer membaca `katalog/katalog-paket.tsv`. Katalog ini menentukan target perangkat, wilayah, bahasa, ragam, lokasi berkas, ukuran, SHA-256, dan lisensi paket.

- [Format katalog paket](panduan/format-katalog-paket.md)
- [Pemeriksaan katalog](pengujian/uji-katalog.sh)
- [Katalog paket](katalog/katalog-paket.tsv)
- [Daftar target perangkat](katalog/target-paket.tsv)

**Status saat ini:** struktur untuk 12 bahasa dan target Android/Linux telah disiapkan, tetapi direktori konten masih berupa penanda dan katalog belum memuat baris rilis. Paket Bibit, Pustaka, dan `dest` belum tersedia untuk diunduh. Jangan menganggap folder penanda sebagai paket yang sudah terbit.

Jalankan pemeriksaan dari akar repositori:

```sh
bash pengujian/uji-katalog.sh
```

Folder `dist/` menyimpan distribusi perangkat, `katalog/` menyimpan daftar rilis, `panduan/` menyimpan panduan, dan `pengujian/` menyimpan pemeriksaan integritas.

## Ketentuan

- [Lisensi repositori](LISENSI-REPOSITORI.md)
- [Lisensi konten](LISENSI-KONTEN.md)
- [Lisensi distribusi](LISENSI-DISTRIBUSI.md)
