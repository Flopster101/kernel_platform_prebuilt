# Sensor Hub HAL
ifneq ($(filter a56x%, $(TARGET_PRODUCT)),)
SHUB_FIRMWARE_NAME := a56x
endif

ifneq ($(filter gts10fe%, $(TARGET_PRODUCT)),)
SHUB_FIRMWARE_NAME := gts10fe
endif

PRODUCT_PACKAGES += \
	android.hardware.sensors-service.multihal \
	libsensorndkbridge

PRODUCT_PACKAGES += \
	sensors.sensorhub \
	sensors.inputvirtual

PRODUCT_COPY_FILES += \
	device/samsung/erd8855/sensorhub/init.sensorhub.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.sensorhub.rc

PRODUCT_COPY_FILES += \
	device/samsung/erd8855/firmware/sensorhub/shub_santa_$(SHUB_FIRMWARE_NAME).bin:$(TARGET_COPY_OUT_VENDOR)/firmware/os.checked.bin