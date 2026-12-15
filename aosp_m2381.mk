# SPDX-License-Identifier: Apache-2.0
# Pure AOSP product entry; hardware settings live in m2381-common.mk.

$(call inherit-product, device/meizu/m2381/m2381-common.mk)

# Exclude AOSP's older protobuf vendorcompat (provided by hardware/lineage/compat),
# AOSP's legacy hardware/qcom/wlan (replaced by hardware/qcom-caf/wlan in root ns),
# and Lineage's Pixel-only libperfmgr directory.
PRODUCT_SOURCE_ROOT_DIRS += \
    -device/meizu/m2381/gms-compat \
    -device/meizu/m2381/display-state/java \
    -vendor/qcom/opensource/core-utils-sys/fwk-detect \
    -vendor/qcom/opensource/vibrator \
    -hardware/qcom-caf/common/nqnfcinfo \
    -prebuilts/misc/protobuf_vendorcompat \
    -hardware/qcom/wlan \
    -hardware/broadcom/wlan \
    -hardware/synaptics/wlan \
    -hardware/lineage/compat \
    -hardware/lineage/interfaces/power-libperfmgr \
    -vendor/m2381-aosp-upstream/display-commonsys-intf

# Supply QCOM SM8550 Soong namespaces in Product phase (read-only in AOSP BoardConfig).
PRODUCT_SOONG_NAMESPACES += \
    vendor/qcom/opensource/display \
    hardware/qcom-caf/bootctrl \
    vendor/qcom/opensource/commonsys/display \
    vendor/qcom/opensource/commonsys-intf/display \
    vendor/qcom/opensource/interfaces/qacs/ambientdatacapture \
    vendor/qcom/opensource/dataservices \
    hardware/qcom-caf/thermal \
    hardware/qcom-caf/wlan \
    hardware/qcom-caf/wlan/qcwcn

# Include LineageOS hardware FCM (e.g. vendor.lineage.livedisplay.IAntiFlicker)
# normally added by vendor/lineage/config/common.mk.
PRODUCT_PACKAGES += \
    framework_compatibility_matrix.lineage.xml

# On pure AOSP (without vendor/lineage/build/tasks/kernel.mk), install the
# prebuilt kernel Image to $(PRODUCT_OUT)/kernel via PRODUCT_COPY_FILES.
PRODUCT_COPY_FILES += \
    device/meizu/m2381-kernel/Image:kernel

# Keep standard Android WinUSB ADB composition on userdebug/eng instead of
# QCOM's multi-interface diag/qdss/rmnet default from init.qcom.usb.sh.
ifneq (,$(filter userdebug eng,$(TARGET_BUILD_VARIANT)))
PRODUCT_VENDOR_PROPERTIES += \
    persist.vendor.usb.config=adb
endif

# Keep the device identity local to this product after all AOSP defaults.
include device/meizu/m2381/m2381-identity.mk
# Optional private release layer (maintainer info, custom branding, etc.).
$(call inherit-product-if-exists, vendor/m2381-release/release.mk)
PRODUCT_NAME := aosp_m2381
