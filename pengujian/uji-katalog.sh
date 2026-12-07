#!/usr/bin/env bash
set -euo pipefail

akar="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
katalog="$akar/katalog/katalog-paket.tsv"
target="$akar/katalog/target-paket.tsv"
merah='\033[31m'; hijau='\033[32m'; ungu='\033[35m'; merahmuda='\033[95m'; reset='\033[0m'
berhasil() { printf "${hijau}[berhasil]${reset} %s\\n" "$*"; }
gagal() { printf "${merah}[gagal]${reset} %s\\n" "$*" >&2; exit 1; }
belum() { printf "${ungu}[belum tersedia]${reset} %s\\n" "$*"; }

printf "${merahmuda}[unicorn]${reset} pengujian katalog unduhan\\n"
[[ -f "$katalog" ]] || gagal "katalog/katalog-paket.tsv tidak ditemukan"
[[ -f "$target" ]] || gagal "katalog/target-paket.tsv tidak ditemukan"

header='id\tversi\tkategori\ttarget\tbenua\tnegara\tbahasa\tragam\turl\tsha256\tukuran_byte\tlisensi\tbahasa_pengguna\tbahasa_program\tstatus'
[[ "$(head -n 1 "$katalog")" == "$header" ]] || gagal "header katalog paket tidak sesuai skema 15 kolom"
header_target=$'target\\tprofil_program\\tstatus_uji\\tarsitektur'
[[ "$(head -n 1 "$target")" == "$header_target" ]] || gagal "header target paket tidak sesuai"
berhasil "struktur katalog dan target valid"

jumlah=0
declare -A id_terpakai=()
while IFS=$'\\t' read -r id versi kategori sasaran benua negara bahasa ragam url sha ukuran lisensi bahasa_pengguna bahasa_program status; do
  [[ -z "${id:-}" ]] && continue
  jumlah=$((jumlah + 1))
  [[ "$id" =~ ^[A-Za-z0-9][A-Za-z0-9._-]{0,99}$ ]] || gagal "id paket tidak aman"
  [[ -z "${id_terpakai[$id]+x}" ]] || gagal "id paket ganda: $id"
  id_terpakai[$id]=1
  [[ "$kategori" == "bibit" || "$kategori" == "pustaka" || "$kategori" == "dest" ]] || gagal "kategori tidak dikenal: $kategori"
  [[ "$sasaran" == "*" || "$sasaran" == android-termux-aarch64 || "$sasaran" == android-native-aarch64 || "$sasaran" == linux-x86_64 || "$sasaran" == linux-aarch64 || "$sasaran" == linux-armv7 || "$sasaran" == linux-armv6 || "$sasaran" == macos-aarch64 || "$sasaran" == macos-x86_64 || "$sasaran" == windows-* || "$sasaran" == freebsd-* || "$sasaran" == openbsd-* || "$sasaran" == netbsd-* || "$sasaran" == dragonflybsd-* || "$sasaran" == solaris-* || "$sasaran" == linux-* ]] || gagal "target tidak dikenal: $sasaran"
  if [[ "$sasaran" != '*' ]]; then
    awk -F '\\t' -v t="$sasaran" 'NR > 1 && $1 == t { found=1 } END { exit !found }' "$target" || gagal "target $sasaran tidak terdaftar"
  elif [[ "$kategori" == "dest" ]]; then
    gagal "paket dest wajib memiliki target perangkat yang eksplisit"
  fi
  [[ "$sha" =~ ^[a-fA-F0-9]{64}$ ]] || gagal "SHA-256 tidak valid untuk $id"
  [[ "$ukuran" =~ ^[0-9]+$ && "$ukuran" -gt 0 ]] || gagal "ukuran tidak valid untuk $id"
  [[ -n "$versi" && -n "$lisensi" && -n "$status" ]] || gagal "metadata wajib kosong untuk $id"
  [[ "$url" != /* && "$url" != http:* && "$url" != https:* && "$url" != *'..'* && "$url" != *\\* && "$url" == *.zip ]] || gagal "URL harus berupa jalur ZIP relatif aman di Unduhan Universe: $url"
  if [[ "$kategori" == "bibit" || "$kategori" == "pustaka" ]]; then
    [[ -n "$bahasa" && "$bahasa" != "*" && ( "$ragam" == "baku" || "$ragam" == "gaul" ) ]] || gagal "paket bahasa wajib menentukan bahasa dan ragam"
    [[ "$url" == "$bahasa/$kategori/$ragam/"* ]] || gagal "jalur $kategori tidak sesuai struktur bahasa: $url"
  else
    [[ "$sasaran" != '*' && "$url" == dist/* ]] || gagal "paket dest wajib bertarget dan berada di dist/"
  fi
  berkas="$akar/$url"
  [[ -f "$berkas" ]] || gagal "berkas paket tidak ditemukan: $url"
  ukuran_aktual="$(wc -c < "$berkas" | tr -d ' ')"
  [[ "$ukuran_aktual" == "$ukuran" ]] || gagal "ukuran $id tidak cocok (katalog=$ukuran aktual=$ukuran_aktual)"
  hash_aktual="$(sha256sum "$berkas" | awk '{print $1}')"
  [[ "${hash_aktual,,}" == "${sha,,}" ]] || gagal "SHA-256 $id tidak cocok"
  case "$status" in tersedia|rilis|siap-unduh) ;; *) gagal "status paket $id bukan status rilis: $status" ;; esac
  berhasil "paket $id tervalidasi"
done < <(tail -n +2 "$katalog")

if (( jumlah == 0 )); then
  belum "Struktur valid, tetapi katalog belum memiliki paket rilis."
  exit 0
fi
berhasil "$jumlah paket lulus pemeriksaan ukuran, hash, target, dan jalur"
