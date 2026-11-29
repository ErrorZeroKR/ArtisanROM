[[ "$TARGET_CODENAME" == "p3s" ]] || return 0

LOG_STEP_IN "- Adding image_codec.samsung.v2 camera node"

VENDOR_LIB_INFO="$(GET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_CAMERA_CONFIG_VENDOR_LIB_INFO")"
if [ "$VENDOR_LIB_INFO" ] && [[ "$VENDOR_LIB_INFO" != *"image_codec.samsung.v2"* ]]; then
    SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_CAMERA_CONFIG_VENDOR_LIB_INFO" "$VENDOR_LIB_INFO,image_codec.samsung.v2"
else
    LOG "- Already present or VENDOR_LIB_INFO empty, skipping"
fi

unset VENDOR_LIB_INFO
LOG_STEP_OUT
