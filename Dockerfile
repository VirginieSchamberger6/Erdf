FROM alpine:latest

# نصب ابزارهای لازم
RUN apk add --no-cache curl unzip

# دانلود و نصب Xray
RUN curl -L -H "Cache-Control: no-cache" -o xray.zip https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip && \
    unzip xray.zip && \
    mv xray /usr/local/bin/xray && \
    rm xray.zip

# کپی اسکریپت و کانفیگ
COPY config.json /etc/xray/config.json
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# پورت پیش‌فرض Koyeb
EXPOSE 8000

CMD ["/entrypoint.sh"]
