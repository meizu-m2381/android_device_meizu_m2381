# Copyright (C) 2025 The LineageOS Project
# SPDX-License-Identifier: Apache-2.0

ifneq ($(LOCAL_MODULE_MAKEFILE),$(SOONG_ANDROID_MK))
$(call pretty-error,mkdir.mk may only be used from Soong)
endif

include $(BUILD_SYSTEM)/base_rules.mk

$(LOCAL_SOONG_INSTALL_DIR):
	@mkdir -p $@

$(LOCAL_BUILT_MODULE): $(LOCAL_SOONG_INSTALL_DIR) $(LOCAL_ADDITIONAL_DEPENDENCIES)
	@mkdir -p $(dir $@)
	@touch $@

ifneq ($(filter $(LOCAL_MODULE),$(PRODUCT_PACKAGES)),)
ALL_DEFAULT_INSTALLED_MODULES += $(LOCAL_SOONG_INSTALL_DIR)
endif
