#!/usr/bin/env bash
set -euo pipefail

akar="$(cd "$(dirname "$0")/.." && pwd)"
katalog="$akar/katalog/katalog-paket.tsv"
target="$akar/katalog/target-paket.tsv"
merah='\033[31m'
hijau='\033[32m'
ungu='\033[35m'
merahmuda='\033[95m'
reset='\033[0m'
berhasil() { printf '%b[berhasil]%b %s\n' "$hijau" "$reset" "$*"; }
gagal() { printf '%b[gagal]%b %s\n' "$merah" "$reset" "$*" >&2; exit 1; }
belum() { printf '%b[belum tersedia]%b %s\n' "$ungu" "$reset" "$*"; }

printf '%b[unicorn]%b pengujian katalog unduhan\n' "$merahmuda" "$reset"
[[ -f "$katalog" ]] || gagal "katalog/katalog-paket.tsv tidak ditemukan"
[[ -f "$target" ]] || gagal "katalog/target-paket.tsv tidak ditemukan"

tab="$(printf '\011')"
header="$(printf 'id\011versi\011kategori\011target\011benua\011negara\011bahasa\011ragam\011url\011sha256\011ukuran_byte\011lisensi\011bahasa_pengguna\011bahasa_program\011status')"
header_target="$(printf 'target\011profil_program\011status_uji\011arsitektur')"
[[ "$(head -n 1 "$katalog")" == "$header" ]] || gagal "header katalog paket tidak sesuai skema 15 kolom"
[[ "$(head -n 1 "$target")" == "$header_target" ]] || gagal "header target paket tidak sesuai"
awk -F "$tab" 'NR > 1 && NF != 15 { exit 1 }' "$katalog" || gagal "ada baris katalog yang bukan 15 kolom"
berhasil "struktur katalog dan target valid"

jumlah=0
sudah=" "
ambil_kolom() { printf '%s\n' "$line" | cut -f "$1"; }
while IFS= read -r line; do
  [[ -z "$line" ]] && continue
  jumlah=$((jumlah + 1))
  id="$(ambil_kolom 1)"
  versi="$(ambil_kolom 2)"
  kategori="$(ambil_kolom 3)"
  sasaran="$(ambil_kolom 4)"
  negara="$(ambil_kolom 6)"
  bahasa="$(ambil_kolom 7)"
  ragam="$(ambil_kolom 8)"
  url="$(ambil_kolom 9)"
  sha="$(ambil_kolom 10)"
  ukuran="$(ambil_kolom 11)"
  lisensi="$(ambil_kolom 12)"
  status="$(ambil_kolom 15)"

  [[ "$id" =~ ^[A-Za-z0-9][A-Za-z0-9._-]{0,99}$ ]] || gagal "id paket tidak aman"
  case "$sudah" in *" $id "*) gagal "id paket ganda: $id" ;; esac
  sudah="$sudah$id "
  [[ "$kategori" == "bibit" || "$kategori" == "pustaka" || "$kategori" == "dest" ]] || gagal "kategori tidak dikenal: $kategori"
  [[ -n "$versi" && -n "$lisensi" && -n "$status" ]] || gagal "metadata wajib kosong untuk $id"
  [[ "$sha" =~ ^[a-fA-F0-9]{64}$ ]] || gagal "SHA-256 tidak valid untuk $id"
  [[ "$ukuran" =~ ^[0-9]+$ && "$ukuran" -gt 0 ]] || gagal "ukuran tidak valid untuk $id"
  case "$url" in
    /*|http:*|https:*|*..*|*\\*) gagal "URL harus berupa jalur relatif aman di Unduhan Universe: $url" ;;
  esac
  [[ "$url" == *.zip ]] || gagal "paket $id bukan arsip ZIP"
  if [[ "$sasaran" == "*" ]]; then
    [[ "$kategori" != "dest" ]] || gagal "paket dest wajib memiliki target perangkat yang eksplisit"
  else
    awk -F "$tab" -v t="$sasaran" 'NR > 1 && $1 == t { found=1 } END { exit !found }' "$target" || gagal "target $sasaran tidak terdaftar"
  fi
  if [[ "$kategori" == "bibit" || "$kategori" == "pustaka" ]]; then
    case "$bahasa" in Indonesia|Inggris|Thailand|Mandarin|Spanyol|Arab|Prancis|Jepang|Korea|Portugis|Jerman|Rusia) ;; *) gagal "bahasa paket tidak dikenal: $bahasa" ;; esac
    [[ "$ragam" == "baku" || "$ragam" == "gaul" ]] || gagal "ragam paket tidak valid: $ragam"
    [[ "$url" == "$bahasa/$kategori/$ragam/"* ]] || gagal "jalur $kategori tidak sesuai struktur bahasa: $url"
  else
    [[ "$sasaran" != "*" && "$url" == dist/* ]] || gagal "paket dest wajib bertarget dan berada di dist/"
  fi
  case "$status" in tersedia|rilis|siap-unduh) ;; *) gagal "status paket $id bukan status rilis: $status" ;; esac
  berkas="$akar/$url"
  [[ -f "$berkas" ]] || gagal "berkas paket tidak ditemukan: $url"
  ukuran_aktual="$(wc -c < "$berkas" | tr -d ' ')"
  [[ "$ukuran_aktual" == "$ukuran" ]] || gagal "ukuran $id tidak cocok (katalog=$ukuran aktual=$ukuran_aktual)"
  hash_aktual="$(sha256sum "$berkas" | cut -d ' ' -f 1)"
  [[ "$(printf '%s' "$hash_aktual" | tr 'A-F' 'a-f')" == "$(printf '%s' "$sha" | tr 'A-F' 'a-f')" ]] || gagal "SHA-256 $id tidak cocok"
  unzip -tqq "$berkas" >/dev/null || gagal "arsip ZIP rusak: $url"
  berhasil "paket $id tervalidasi"
done < <(tail -n +2 "$katalog")

if (( jumlah == 0 )); then
  belum "Struktur valid, tetapi katalog belum memiliki paket rilis."
  exit 0
fi
berhasil "$jumlah paket lulus pemeriksaan ukuran, hash, target, jalur, dan ZIP"
