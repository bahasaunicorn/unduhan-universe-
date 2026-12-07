# Unduhan Universe

Pusat katalog dan distribusi paket untuk ekosistem Bahasa Unicorn.

## Status repositori

Repositori memisahkan arsip sumber yang baru diterima dari paket rilis yang sudah siap dipasang. Katalog rilis resmi hanya boleh memuat paket yang berkas, checksum, ukuran, target, lisensi, dan URL-nya sudah diverifikasi.

- Katalog rilis: `katalog/katalog-paket.tsv`.
- Daftar arsip masuk: `katalog/arsip-masuk.tsv`.
- Katalog target: `katalog/target-paket.tsv`.
- Pemeriksaan otomatis: `pengujian/uji-katalog.sh`.

## Arsip masuk VieUnicorn 26

Pada 7 Desember 2026, diterima satu bundel VieUnicorn 26 yang berisi 20 arsip patch berurutan dari B46 sampai B50A.6.5. Pemeriksaan integritas arsip dan checksum lulus. Rincian berkas serta hash dicatat di `katalog/arsip-masuk.tsv`, sedangkan batas pemeriksaannya dijelaskan di `panduan/pemeriksaan-arsip-vieunicorn26-b50a-jalur-selfhosting.md`.

Bundel ini belum dimasukkan ke katalog rilis resmi. Berkas biner belum diterbitkan di repositori ini dan arsip sumber tidak menyertakan pernyataan lisensi. Jangan menganggapnya sebagai paket yang sudah bisa dipasang melalui katalog installer.

Dokumentasi sumber menyatakan B50A.1 sampai B50A.6.5 telah dikonsolidasikan. B50B sampai B50J secara eksplisit masih belum selesai atau belum terbukti; repositori ini tidak menaikkan status tahap tersebut.

## Prinsip

1. Jangan menampilkan paket sebagai tersedia jika berkas rilis, checksum, ukuran, URL, dan lisensinya belum diverifikasi.
2. Setiap paket harus memiliki target yang jelas dan metadata versi.
3. Arsip masuk tidak otomatis menjadi paket rilis.
4. Informasi yang belum diverifikasi harus ditandai secara terbuka.

## Pengembangan

Lihat panduan pada direktori `panduan/`.
