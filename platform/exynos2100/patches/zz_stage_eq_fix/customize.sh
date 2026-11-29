F="$WORK_DIR/system/system/etc/stage_policy.conf"
LOG_STEP_IN "- Removing duplicate SoundBoosterEQ from sub1 integ-post"
if [ ! -f "$F" ]; then
    echo "stage_policy.conf not found: $F"
    exit 1
fi
sed -i 's/^\([[:space:]]*integ-post \)STAGE_EFFECT_ADAPTSOUND|STAGE_EFFECT_SOUNDBOOSTER_EQ[[:space:]]*$/\1STAGE_EFFECT_ADAPTSOUND/' "$F"
echo "remaining ADAPTSOUND|EQ lines: $(grep -c 'STAGE_EFFECT_ADAPTSOUND|STAGE_EFFECT_SOUNDBOOSTER_EQ' "$F")"
LOG_STEP_OUT
