#!/bin/sh
# odak'ı ~/.local altına kurar. Başka yer için: PREFIX=/usr/local sh kur.sh
# Kaldırmak için: sh kur.sh kaldir
set -eu
PREFIX="${PREFIX:-$HOME/.local}"
cd "$(dirname "$0")"

if [ "${1:-}" = kaldir ]; then
    rm -f "$PREFIX/bin/odak" "$PREFIX/share/odak/sozler.txt"
    rmdir "$PREFIX/share/odak" 2>/dev/null || true
    echo "Kaldırıldı. Çalışma kayıtların duruyor: ~/.local/state/odak"
    exit
fi

command -v zsh >/dev/null || { echo "odak için zsh gerekli." >&2; exit 1; }
mkdir -p "$PREFIX/bin" "$PREFIX/share/odak"
cp odak "$PREFIX/bin/odak"
chmod 755 "$PREFIX/bin/odak"
cp sozler.txt "$PREFIX/share/odak/sozler.txt"
echo "Kuruldu: $PREFIX/bin/odak"
case ":$PATH:" in
    *":$PREFIX/bin:"*) ;;
    *) echo "Not: $PREFIX/bin PATH içinde değil, kabuk ayarına eklemelisin." ;;
esac
