#!/bin/sh
set -eu
tmp=$(mktemp)
cat > "$tmp"
add=$(crontab -l 2>/dev/null | diff -u - "$tmp" | grep -c '^+[^+]' || true)
del=$(crontab -l 2>/dev/null | diff -u - "$tmp" | grep -c '^-[^-]' || true)
rm -f "$tmp"
[ -n "${NO_COLOR:-}" ] && printf 'added=%d removed=%d\n' "$add" "$del" || printf '\033[32madded=%d\033[0m \033[31mremoved=%d\033[0m\n' "$add" "$del"