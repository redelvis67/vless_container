# Образ Xray с Docker Hub (обычно быстрее качается)
FROM teddysun/xray:latest

# Конфиг монтируется через volume, здесь только копия по умолчанию
COPY config.json /etc/xray/config.json

# SOCKS5 и HTTP-прокси
EXPOSE 15180 15080

ENTRYPOINT ["xray", "run", "-c", "/etc/xray/config.json"]
