
# Inherit from common
-include $(COMMON_PATH)/BoardConfigCommon.mk

# Recovery
TARGET_OTA_ASSERT_DEVICE := NX769J

# TWRP specific build flags
TW_FRAMERATE := 120

# Enable event log
# TWRP_EVENT_LOGGING := true

# Fix Touchscreen issue
TW_NO_SCREEN_BLANK := true

# Use rm instead of the format
TW_ALWAYS_RMRF := true

# Vibrator
# TW_USE_QCOM_HAPTICS_VIBRATOR := true
TW_SUPPORT_INPUT_AIDL_HAPTICS := true
TW_SUPPORT_INPUT_AIDL_HAPTICS_FIX_OFF := true

TARGET_RECOVERY_DEVICE_MODULES += libexpat android.hardware.vibrator-V2-ndk
RECOVERY_LIBRARY_SOURCE_FILES += \
     $(TARGET_OUT_SHARED_LIBRARIES)/libexpat.so \
    $(TARGET_OUT_SHARED_LIBRARIES)/android.hardware.vibrator-V2-ndk.so