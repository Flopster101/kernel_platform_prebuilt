#############################################################################################
## Includes NFC Packages
#############################################################################################

# Modify it to project environment
LOCAL_PATH                     := device/samsung/erd8855
BOARD_USES_SAMSUNG_NFC_CHIP    := sen6

$(warning "Building S.LSI SEC NFC packages ")
# HAL
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/nfc/init.nfc.sec.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.nfc.sec.rc \

# firmware (old SEN6 chip)
#PRODUCT_COPY_FILES += \
#    $(LOCAL_PATH)/nfc/bin/sec_s3nsen6_firmware.bin:$(TARGET_COPY_OUT_VENDOR)/firmware/nfc/sec_s3nsen6_firmware.bin \
#    $(LOCAL_PATH)/nfc/bin/sec_s3nsen6_swreg.bin:$(TARGET_COPY_OUT_VENDOR)/etc/nfc/sec_s3nsen6_swreg.bin \
#    $(LOCAL_PATH)/nfc/bin/sec_s3nsen6_hwreg.bin:$(TARGET_COPY_OUT_VENDOR)/etc/nfc/sec_s3nsen6_hwreg.bin

# firmware (new SEN6 chip)
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/nfc/bin/sec_s3nsen6_firmware_7_0_188.bin:$(TARGET_COPY_OUT_VENDOR)/firmware/nfc/sec_s3nsen6_firmware.bin \
    $(LOCAL_PATH)/nfc/bin/sec_s3nsen6_swreg_7_0_188.bin:$(TARGET_COPY_OUT_VENDOR)/etc/nfc/sec_s3nsen6_swreg.bin \
    $(LOCAL_PATH)/nfc/bin/sec_s3nsen6_hwreg_7_0_188.bin:$(TARGET_COPY_OUT_VENDOR)/etc/nfc/sec_s3nsen6_hwreg.bin

# Feature files + configuration
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/nfc/configs/libnfc-nci_debug.conf:$(TARGET_COPY_OUT_VENDOR)/etc/libnfc-nci.conf \
    $(LOCAL_PATH)/nfc/configs/libnfc-sec-vendor.conf:$(TARGET_COPY_OUT_VENDOR)/etc/libnfc-sec-vendor.conf

PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.nfc.xml:system/etc/permissions/android.hardware.nfc.xml \
    frameworks/native/data/etc/android.hardware.nfc.hce.xml:system/etc/permissions/android.hardware.nfc.hce.xml \
    frameworks/native/data/etc/android.hardware.nfc.hcef.xml:system/etc/permissions/android.hardware.nfc.hcef.xml \
    frameworks/native/data/etc/android.hardware.nfc.uicc.xml:system/etc/permissions/android.hardware.nfc.uicc.xml \
    frameworks/native/data/etc/android.hardware.nfc.ese.xml:system/etc/permissions/android.hardware.nfc.ese.xml \
    $(LOCAL_PATH)/nfc/android.software.nfc.beam.xml:system/etc/permissions/android.software.nfc.beam.xml

# HIDL service
#PRODUCT_PACKAGES += \
#    android.hardware.nfc@1.2-service.sec \

# AIDL service
PRODUCT_PACKAGES += \
    android.hardware.nfc-service.sec \
    nfc_nci_sec \

# LSI MW NFC service
#PRODUCT_PACKAGES += \
#    libnfc-sec \
#    libnfc_sec_jni \
#    NfcSec \
#    Tag \

# GSI MW NFC service
PRODUCT_PACKAGES += \
    libnfc-nci \
    libnfc_nci_jni \
    NfcNci \
    Tag \
