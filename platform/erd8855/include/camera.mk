#
# Copyright (C) 2024 The Android Open Source Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

HAL_NAME := $(BOARD_CAMERA_HAL_TARGET)

# Copy Camera HAL PlugIn Libraries
include vendor/samsung_slsi/exynos/camera/$(HAL_NAME)/common/camera.mk

ifneq ($(filter a56x% gts10fe%, $(TARGET_PRODUCT)),)
include vendor/samsung_slsi/exynos/camera/$(HAL_NAME)/mcd/Interface/VendorPrebuilt/R24/camera.mk
endif

# Camera hwcorelibs : libexynosgdc, libHDRMetaGenerator, libvra, ...
$(call inherit-product-if-exists, vendor/samsung_slsi/exynos/camera/$(HAL_NAME)/hwcorelib/hwcorelibs.mk)

$(warning #############################################)
$(warning # TARGET_PRODUCT : $(TARGET_PRODUCT))
ifneq ($(filter a56x% gts10fe%, $(TARGET_PRODUCT)),)
$(warning #############################################)
$(warning # TARGET_SOC : $(TARGET_SOC))
PRODUCT_PACKAGES += \
    libuniplugin \
    libdualcam_refocus_video \
    libdualcam_refocus_image \
    liblivefocus_preview_interface \
    liblivefocus_preview_engine \
    liblivefocus_capture_interface \
    liblivefocus_capture_engine \
    libhypermotion_interface \
    libhypermotion_core \
    libvideobeauty_interface \
    libsaiv_BeautySolutionVideo \
    libeis_interface \
    libeis_core \
    lib_supernight_interface \
    libautotracking_interface \
    libbodyid.arcsoft \
    libzoomroi.samsung \
    libai_denoiser_interface \
    libhdraid.gpu.arcsoft \
    libhdraid.npu.arcsoft
endif

# Camera HAL
PRODUCT_PACKAGES += \
    vendor.samsung.hardware.camera.provider-service_64 \
    camera.$(TARGET_SOC)

ifneq ($(filter gts10fe%, $(TARGET_PRODUCT)),)
PRODUCT_COPY_FILES += \
	frameworks/native/data/etc/android.hardware.camera.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.camera.xml \
	frameworks/native/data/etc/android.hardware.camera.front.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.camera.front.xml \
	frameworks/native/data/etc/android.hardware.camera.autofocus.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.camera.autofocus.xml
else
PRODUCT_COPY_FILES += \
	frameworks/native/data/etc/android.hardware.camera.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.camera.xml \
	frameworks/native/data/etc/android.hardware.camera.front.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.camera.front.xml \
	frameworks/native/data/etc/android.hardware.camera.autofocus.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.camera.autofocus.xml \
	frameworks/native/data/etc/android.hardware.camera.flash-autofocus.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.camera.flash-autofocus.xml
endif

# Camera
PRODUCT_COPY_FILES += \
    device/samsung/erd8855/media_profiles.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_profiles_V1_0.xml

