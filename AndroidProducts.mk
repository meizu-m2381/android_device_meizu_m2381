#
# SPDX-License-Identifier: Apache-2.0
#

PRODUCT_MAKEFILES := \
    $(LOCAL_DIR)/aosp_m2381.mk

ifneq ($(wildcard vendor/lineage/config/common_full_phone.mk),)
PRODUCT_MAKEFILES += $(LOCAL_DIR)/lineage_m2381.mk
endif

# Do not register a PixelOS product against a pure LineageOS or AOSP tree.
ifneq ($(wildcard vendor/custom/config/common_full_phone.mk),)
PRODUCT_MAKEFILES += $(LOCAL_DIR)/custom_m2381.mk

# Use the target tree's release token (Android 16 bp4a / Android 17 cp2a).
M2381_TARGET_RELEASE := $(strip $(shell sed -n 's/^aosp_target_release=//p' vendor/lineage/vars/aosp_target_release))
ifneq ($(M2381_TARGET_RELEASE),)
COMMON_LUNCH_CHOICES := \
    custom_m2381-$(M2381_TARGET_RELEASE)-user \
    custom_m2381-$(M2381_TARGET_RELEASE)-userdebug \
    custom_m2381-$(M2381_TARGET_RELEASE)-eng
endif
else ifneq ($(wildcard vendor/lineage/vars/aosp_target_release),)
M2381_TARGET_RELEASE := $(strip $(shell sed -n 's/^aosp_target_release=//p' vendor/lineage/vars/aosp_target_release))
ifneq ($(M2381_TARGET_RELEASE),)
COMMON_LUNCH_CHOICES := \
    lineage_m2381-$(M2381_TARGET_RELEASE)-user \
    lineage_m2381-$(M2381_TARGET_RELEASE)-userdebug \
    lineage_m2381-$(M2381_TARGET_RELEASE)-eng
endif
else
M2381_AOSP_RELEASE := $(if $(wildcard build/release/release_configs/cp4a.textproto),cp4a,trunk_staging)
COMMON_LUNCH_CHOICES := \
    aosp_m2381-$(M2381_AOSP_RELEASE)-user \
    aosp_m2381-$(M2381_AOSP_RELEASE)-userdebug \
    aosp_m2381-$(M2381_AOSP_RELEASE)-eng
endif

# Lineage-based ROMs should use their branch's own release token in lunch:
# lineage_m2381-<release>-userdebug. Do not assume every branch uses bp4a.
