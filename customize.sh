#!/system/bin/sh
ui_print " "
ui_print "  WebView Provider (Google WebView) v2.0.1"
ui_print "  ========================================"
ui_print " "
ui_print "  Installs Google WebView as a system app and"
ui_print "  registers it as the system WebView provider"
ui_print "  (product overlay). The stock F50 ships no usable"
ui_print "  WebView — apps with embedded web views break"
ui_print "  without this."
ui_print " "
ui_print "  ~247MB (the bundled WebView APK). Reboot to apply."
ui_print " "

# The APK must be world-readable with the apk_data_file SELinux context;
# post-fs-data.sh re-asserts this on every boot, but set it now too.
set_perm "$MODPATH/system/app/WebViewGoogle/WebViewGoogle.apk" 0 0 0644
set_perm "$MODPATH/system/product/overlay/WebViewConfigOverlay.apk" 0 0 0644
set_perm "$MODPATH/post-fs-data.sh" 0 0 0755

ui_print "  [OK] Installed. Reboot, then verify in"
ui_print "       Settings → Apps → Android System WebView."
ui_print " "
