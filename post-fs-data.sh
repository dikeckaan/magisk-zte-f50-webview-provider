#!/system/bin/sh
MODDIR=${0%/*}
chmod 644 "$MODDIR/system/app/WebViewGoogle/WebViewGoogle.apk"
chcon u:object_r:apk_data_file:s0 "$MODDIR/system/app/WebViewGoogle/WebViewGoogle.apk"
