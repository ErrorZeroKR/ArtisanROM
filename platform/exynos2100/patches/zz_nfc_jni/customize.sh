LOG_STEP_IN "- Importing modern NFC JNI and interfaces for NXP SN100U (core in /vendor)"
ADD_TO_WORK_DIR "pa3qzcx" "system" "system/lib64/libnfc_nci_jni.so" \
    0 0 644 "u:object_r:system_lib_file:s0"
for NFC_LIB in "android.hardware.nfc@1.0.so" "android.hardware.nfc@1.1.so" \
        "android.hardware.nfc@1.2.so" "android.hardware.nfc-V1-ndk.so"; do
    cp -f "$SRC_DIR/prebuilts/samsung/pa3qzcx/vendor/lib64/$NFC_LIB" \
        "$WORK_DIR/system/system/lib64/$NFC_LIB"
    SET_METADATA "system" "system/lib64/$NFC_LIB" 0 0 644 "u:object_r:system_lib_file:s0"
done
unset NFC_LIB
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/lib64/vendor.samsung.hardware.nfc@2.0.so" \
    0 0 644 "u:object_r:system_lib_file:s0"
LOG_STEP_OUT
