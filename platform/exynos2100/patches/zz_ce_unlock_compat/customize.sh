LOG_STEP_IN "- Forcing token-less unlockCeStorage path (first_api_level 30 vs S926B vold)"
SMALI_PATCH "system" "system/framework/services.jar" \
    "smali/com/android/server/locksettings/LockSettingsService.smali" "replace" \
    "unlockCeStorage(ILcom/android/server/locksettings/SyntheticPasswordManager\$SyntheticPassword;)V" \
    "const/16 v6, 0x1e" "const/16 v6, 0x0"
LOG_STEP_OUT
