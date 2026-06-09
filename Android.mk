LOCAL_PATH := $(call my-dir)

# Only scan subdirectories for Tinker Board 3 products to avoid
# Soong build issues when building other products (e.g. ssi_16_arm64)
ifneq (,$(filter Tinker_Board_3 Tinker_Board_3N Tinker_Board_3_RV Sanden_CM Sanden_VM,$(PRODUCT_ASUS_NAME)))
include $(call all-makefiles-under,$(LOCAL_PATH))
endif
