#!/bin/sh
# جایگزینی متغیر محیطی UUID در فایل کانفیگ
sed -i "s/UUID-PLACEHOLDER/$UUID/g" /etc/xray/config.json
# اجرای برنامه
/usr/local/bin/xray -config /etc/xray/config.json
