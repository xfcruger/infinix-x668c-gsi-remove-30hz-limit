#!/system/bin/sh

SKIPUNZIP=1
MIN_MAGISK=26400

if [ -z "$MAGISK_VER_CODE" ] || [ "$MAGISK_VER_CODE" -lt "$MIN_MAGISK" ]; then
  abort "! Requires Magisk 26.4+ (current: ${MAGISK_VER:-unknown})"
fi

ui_print "- Infinix Hot 12 Pro (X668C) GSI remove 30Hz camera limit"
ui_print "- Setting props: cam.preview.fps & cam.record.fps = 9999"
ui_print "- Magisk: ${MAGISK_VER} (${MAGISK_VER_CODE})"

ui_print "- Extracting module files"
unzip -oq "$ZIPFILE" -x 'META-INF/*' -d "$MODPATH"

ui_print "- Setting permissions"
set_perm_recursive "$MODPATH" 0 0 0755 0644
