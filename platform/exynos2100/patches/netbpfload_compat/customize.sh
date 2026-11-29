# The 5.4 kernel is below the 5.10 floor enforced by netbpfload
# ("Android 25Q4 requires kernel 5.10"); bpfloader failing reboots the device
# (reboot_on_failure -> bpfloader-failed). Ship a netbpfload with the version
# gate patched out inside a re-signed tethering APEX (same version 361524140).
LOG_STEP_IN "- Installing tethering APEX with patched netbpfload"
DELETE_FROM_WORK_DIR "system" "system/apex/com.google.android.tethering_compressed.apex"
EVAL "cp -a \"$MODPATH/com.android.tethering.apex\" \"$WORK_DIR/system/system/apex/com.android.tethering.apex\""
SET_METADATA "system" "system/apex/com.android.tethering.apex" 0 0 644 "u:object_r:system_file:s0"
LOG_STEP_OUT
