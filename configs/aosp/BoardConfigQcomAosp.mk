# SPDX-License-Identifier: Apache-2.0
# Board-phase subset of hardware/qcom-caf/common/BoardConfigQcom.mk for
# standalone AOSP builds where PRODUCT_SOONG_NAMESPACES is read-only during
# BoardConfig evaluation (those namespaces are set in aosp_m2381.mk instead).

include hardware/qcom-caf/common/qcom_boards.mk
include hardware/qcom-caf/common/qcom_defs.mk

BOARD_USES_ADRENO := true
BOARD_USES_FULL_RECOVERY_IMAGE ?= true
TARGET_USES_QCOM_AUDIO_AR ?= true

ifeq ($(AUDIO_FEATURE_ENABLED_AGM_HIDL),true)
    $(call soong_config_set,qtiaudio,feature_agm_hidl,true)
endif
ifeq ($(AUDIO_FEATURE_ENABLED_GEF_SUPPORT),true)
    $(call soong_config_set,qtiaudio,feature_gef_support,true)
endif
ifeq ($(AUDIO_FEATURE_ENABLED_INSTANCE_ID),true)
    $(call soong_config_set,qtiaudio,feature_instance_id,true)
endif
ifeq ($(AUDIO_FEATURE_ENABLED_KEEP_ALIVE),true)
    $(call soong_config_set,qtiaudio,feature_keep_alive,true)
endif
ifeq ($(AUDIO_FEATURE_ENABLED_PAL_HIDL),true)
    $(call soong_config_set,qtiaudio,feature_pal_hidl,true)
endif
ifeq ($(BOARD_SUPPORTS_SOUND_TRIGGER),true)
    $(call soong_config_set,qtiaudio,feature_sound_trigger,true)
endif
ifeq ($(AUDIO_FEATURE_ENABLED_SVA_MULTI_STAGE),true)
    $(call soong_config_set,qtiaudio,feature_sva_multi_stage,true)
endif

SOONG_CONFIG_NAMESPACES += qtidisplay
SOONG_CONFIG_qtidisplay += \
    composer_version \
    drmpp \
    headless \
    llvmsa \
    gralloc4 \
    displayconfig_enabled \
    udfps \
    default \
    master_side_cp \
    shift_horizontal \
    shift_vertical \
    smmu_proxy \
    var1 \
    var2 \
    var3 \
    hwasan \
    hw_fence_disabled \
    hy11 \
    hy22 \
    hy33 \
    llvmcov \
    mapper_ext \
    ubwcp_headers \
    wide_color \
    target_kernel_version \
    target_no_camera_custom_format \
    target_no_raw10_custom_format \
    target_uses_aligned_ycbcr_height \
    target_uses_aligned_ycrcb_height \
    target_uses_legacy_buffer_alignment \
    target_uses_unaligned_nv21_zsl \
    target_uses_unaligned_ycrcb \
    target_uses_ycrcb_camera_preview \
    target_uses_ycrcb_venus_camera_preview

SOONG_CONFIG_qtidisplay_composer_version ?= v3_3
SOONG_CONFIG_qtidisplay_drmpp := true
SOONG_CONFIG_qtidisplay_headless ?= false
SOONG_CONFIG_qtidisplay_llvmsa ?= false
SOONG_CONFIG_qtidisplay_gralloc4 := true
SOONG_CONFIG_qtidisplay_displayconfig_enabled ?= false
SOONG_CONFIG_qtidisplay_udfps ?= false
SOONG_CONFIG_qtidisplay_default ?= true
SOONG_CONFIG_qtidisplay_master_side_cp ?= false
SOONG_CONFIG_qtidisplay_shift_horizontal ?= 0
SOONG_CONFIG_qtidisplay_shift_vertical ?= 0
SOONG_CONFIG_qtidisplay_smmu_proxy ?= false
SOONG_CONFIG_qtidisplay_var1 ?= false
SOONG_CONFIG_qtidisplay_var2 ?= false
SOONG_CONFIG_qtidisplay_var3 ?= false
SOONG_CONFIG_qtidisplay_hwasan ?= false
SOONG_CONFIG_qtidisplay_hw_fence_disabled ?= false
SOONG_CONFIG_qtidisplay_hy11 ?= false
SOONG_CONFIG_qtidisplay_hy22 ?= false
SOONG_CONFIG_qtidisplay_hy33 ?= false
SOONG_CONFIG_qtidisplay_llvmcov ?= false
SOONG_CONFIG_qtidisplay_mapper_ext ?= true
SOONG_CONFIG_qtidisplay_ubwcp_headers ?= false
SOONG_CONFIG_qtidisplay_wide_color ?= false
SOONG_CONFIG_qtidisplay_target_kernel_version := $(TARGET_KERNEL_VERSION)
SOONG_CONFIG_qtidisplay_target_no_camera_custom_format ?= false
SOONG_CONFIG_qtidisplay_target_no_raw10_custom_format ?= false
SOONG_CONFIG_qtidisplay_target_uses_aligned_ycbcr_height ?= false
SOONG_CONFIG_qtidisplay_target_uses_aligned_ycrcb_height ?= false
SOONG_CONFIG_qtidisplay_target_uses_legacy_buffer_alignment ?= false
SOONG_CONFIG_qtidisplay_target_uses_unaligned_nv21_zsl ?= false
SOONG_CONFIG_qtidisplay_target_uses_unaligned_ycrcb ?= false
SOONG_CONFIG_qtidisplay_target_uses_ycrcb_camera_preview ?= false
SOONG_CONFIG_qtidisplay_target_uses_ycrcb_venus_camera_preview ?= false

TARGET_ADDITIONAL_GRALLOC_10_USAGE_BITS ?= 0
TARGET_ADDITIONAL_GRALLOC_10_USAGE_BITS += | (1 << 13) | (1 << 21) | (1 << 27)

TARGET_GRALLOC_HANDLE_HAS_CUSTOM_CONTENT_MD_RESERVED_SIZE ?= true
TARGET_GRALLOC_HANDLE_HAS_RESERVED_SIZE ?= true
TARGET_GRALLOC_HANDLE_HAS_UBWCP_FORMAT ?= false

$(call soong_config_set,qtidisplay,gralloc_handle_has_custom_content_md_reserved_size,$(TARGET_GRALLOC_HANDLE_HAS_CUSTOM_CONTENT_MD_RESERVED_SIZE))
$(call soong_config_set,qtidisplay,gralloc_handle_has_reserved_size,$(TARGET_GRALLOC_HANDLE_HAS_RESERVED_SIZE))
$(call soong_config_set,qtidisplay,gralloc_handle_has_ubwcp_format,$(TARGET_GRALLOC_HANDLE_HAS_UBWCP_FORMAT))
$(call soong_config_set,qtidisplay,libdisplayconfig_qti_namespace,$(QCOM_SOONG_NAMESPACE))
$(call soong_config_set,qtidisplay,headers_namespace,vendor/qcom/opensource/commonsys-intf/display)

BOARD_AVB_SYSTEM_ADD_HASHTREE_FOOTER_ARGS += --hash_algorithm sha256
BOARD_AVB_SYSTEM_DLKM_ADD_HASHTREE_FOOTER_ARGS += --hash_algorithm sha256
BOARD_AVB_SYSTEM_EXT_ADD_HASHTREE_FOOTER_ARGS += --hash_algorithm sha256
BOARD_AVB_SYSTEM_OTHER_ADD_HASHTREE_FOOTER_ARGS += --hash_algorithm sha256
BOARD_AVB_ODM_ADD_HASHTREE_FOOTER_ARGS += --hash_algorithm sha256
BOARD_AVB_ODM_DLKM_ADD_HASHTREE_FOOTER_ARGS += --hash_algorithm sha256
BOARD_AVB_PRODUCT_ADD_HASHTREE_FOOTER_ARGS += --hash_algorithm sha256
BOARD_AVB_VENDOR_ADD_HASHTREE_FOOTER_ARGS += --hash_algorithm sha256
BOARD_AVB_VENDOR_DLKM_ADD_HASHTREE_FOOTER_ARGS += --hash_algorithm sha256

# Disable legacy 9-arg WPA_PASN_LIB path in qcwcn wifi_hal on AOSP CP4A, and
# point wpa_supplicant/hostapd at the -fcommon root-namespace qcwcn cmd bridge.
$(call soong_config_set,wifi,libpasn_support,false)
BOARD_HOSTAPD_PRIVATE_LIB := m2381_aosp_lib_driver_cmd_qcwcn
BOARD_WPA_SUPPLICANT_PRIVATE_LIB := m2381_aosp_lib_driver_cmd_qcwcn

# Allow the standalone AOSP mkdir Soong plugin replacing vendor/lineage/build/soong.
BUILD_BROKEN_PLUGIN_VALIDATION += soong-m2381-aosp-mkdir
