#!/bin/bash

# Target URL dari repositori blocklist standar industri (StevenBlack)
URL="https://raw.githubusercontent.com/StevenBlack/hosts/master/hosts"
TMP_FILE="/tmp/new_hosts"
TARGET="/etc/hosts"

echo "Memulai penarikan data intelijen ancaman terbaru..."

# Unduh daftar secara diam-diam (-s)
curl -s $URL -o $TMP_FILE

# Validasi: Pastikan file berhasil diunduh dan tidak kosong
if [ -s "$TMP_FILE" ]; then
    echo "Data valid. Mem-backup file hosts lama..."
    cp $TARGET ${TARGET}.bak
    
    echo "Mengeksekusi pembaruan..."
    # Menimpa file hosts dengan wewenang root
    cat $TMP_FILE > $TARGET
    
    echo "Membilas cache DNS lokal..."
    resolvectl flush-caches
    
    echo "[SUKSES] Sistem sekarang dilindungi oleh daftar hitam terbaru."
else
    echo "[GAGAL] File kosong atau koneksi terputus. Menggugurkan operasi."
    exit 1
fi
