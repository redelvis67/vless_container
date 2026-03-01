#!/bin/bash
# Проверка IP: напрямую и через VLESS-мост (прокси на 127.0.0.1:15180)

set -e
PROXY="socks5h://127.0.0.1:15180"
API="https://api.ipify.org"

echo "=== IP без прокси (ваш реальный) ==="
curl -s --connect-timeout 5 "$API" || echo "Ошибка запроса"
echo ""
echo ""
echo "=== IP через VLESS-мост (SOCKS5 127.0.0.1:15180) ==="
curl -s --connect-timeout 10 --proxy "$PROXY" "$API" || echo "Ошибка запроса (контейнер запущен?)"
echo ""
