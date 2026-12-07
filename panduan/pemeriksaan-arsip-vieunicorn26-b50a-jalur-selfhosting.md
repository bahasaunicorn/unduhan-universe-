# Pemeriksaan arsip VieUnicorn 26 — B50A sampai jalur self-hosting

Tanggal pemeriksaan: 7 Desember 2026.

## Berkas sumber

- Nama: `VieUnicorn26-Paket-Tunggal-B50A-J-Jalur-SelfHosting.zip`
- Ukuran: 606.486 byte.
- SHA-256: `5ae7a0cd0d4f74f36fe8af9c852d86e41cf000fae9c9885b648c6452156986c0`.
- Isi utama: 20 arsip patch bernomor 00 sampai 19, dua skrip shell, satu dokumen peta tahap, dan satu daftar checksum.

## Pemeriksaan yang benar-benar dijalankan

- 20 dari 20 arsip patch dapat dibuka dan CRC ZIP internal lulus.
- 23 dari 23 entri pada daftar SHA-256 cocok dengan isi berkas yang ada di bundel.
- Tidak ditemukan jalur absolut, komponen jalur `..`, atau entri symlink pada arsip luar maupun arsip patch di dalamnya.
- Kedua skrip shell lulus pemeriksaan sintaks `bash -n`.

Rincian ukuran dan hash masing-masing patch dicatat pada `katalog/arsip-masuk.tsv`.

## Batas pemeriksaan

Pemeriksaan di atas hanya memvalidasi integritas dan struktur arsip. Penguji konsolidasi `go test`, `go vet`, pembangunan CLI, serta pemasangan ke checkout sumber VieUnicorn 26 belum dijalankan dalam pemeriksaan ini karena bundel ini berisi patch ZIP, bukan checkout lengkap repositori.

Dokumen sumber menyebut konsolidasi B46 sampai B50A.6.5. Dokumen itu juga menyebut B50B sampai B50J belum selesai atau belum terbukti, dan menyatakan bahwa jalur bootstrap masih memiliki batasan. Status tersebut dipertahankan apa adanya.

## Status penerbitan

Arsip belum menjadi rilis Unduhan Universe. Arsip biner belum disalin ke repositori GitHub dan tidak ditemukan pernyataan lisensi di dalam bundel. Karena itu, berkas ini dicatat sebagai arsip masuk dan tidak ditambahkan ke `katalog/katalog-paket.tsv`.