#
# Copyright (c) 2020 Rockchip Electronics Co., Ltd
#
LOCAL_PATH := device/asus/tinker_board_3

# Set system properties identifying the chipset
#PRODUCT_VENDOR_PROPERTIES += ro.soc.model=RK3566
PRODUCT_PACKAGES += \
    displayd \
    libion

PRODUCT_PACKAGES += \
    RockchipPinnerService

TARGET_SYSTEM_PROP += device/asus/tinker_board_3/rk356x.prop
# enable this for support f2fs with data partion
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE := f2fs

# This ensures the needed build tools are available.
# TODO: make non-linux builds happy with external/f2fs-tool; system/extras/f2fs_utils
ifeq ($(HOST_OS),linux)
  TARGET_USERIMAGES_USE_F2FS := true
endif

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/wake_lock_filter.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/wake_lock_filter.xml

# Get the long list of APNs
PRODUCT_COPY_FILES += $(LOCAL_PATH)/phone/apns-full-conf.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/apns-conf.xml
PRODUCT_COPY_FILES += $(LOCAL_PATH)/phone/spn-conf.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/spn-conf.xml
PRODUCT_PROPERTY_OVERRIDES += \
    ro.product.ota.host = 192.168.1.1:8888 \
    ro.vendor.sdkversion = $(CURRENT_SDK_VERSION) \
    vendor.gralloc.disable_afbc = 0

#skip PrimeCache on boot.Can improve the boot speed
PRODUCT_SYSTEM_PROPERTIES += \
        service.sf.prime_shader_cache=0
#       debug.renderengine.backend=gles

#
# add Rockchip properties here
#
PRODUCT_PROPERTY_OVERRIDES += \
                ro.ril.ecclist=112,911 \
                ro.opengles.version=196610 \
                wifi.interface=wlan0 \
                ro.audio.monitorOrientation=true \
                debug.nfc.fw_download=false \
                debug.nfc.se=false \
                vendor.hwc.compose_policy=1 \
                sys.wallpaper.rgb565=0 \
                sf.power.control=2073600 \
                sys.rkadb.root=0 \
                ro.sf.fakerotation=false \
                ro.tether.denied=false \
                sys.resolution.changed=false \
                ro.default.size=100 \
                ro.product.usbfactory=rockchip_usb \
                wifi.supplicant_scan_interval=15 \
                ro.factory.tool=0 \
                ro.kernel.android.checkjni=0 \
                ro.build.shutdown_timeout=6 \
                persist.enable_task_snapshots=false \
                ro.vendor.frameratelock=true

BOARD_SEPOLICY_DIRS += \
    device/asus/tinker_board_3/sepolicy/dtoverlay \
    device/asus/tinker_board_3/sepolicy/AsusDebugger \
    device/asus/tinker_board_3/sepolicy/vendor \
    device/asus/tinker_board_3/sepolicy/media \
    device/asus/tinker_board_3/sepolicy/system

# Include thermal HAL module
BOARD_ROCKCHIP_THERMAL := true
$(call inherit-product, device/rockchip/common/modules/thermal.mk)

# kiosk
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/kiosk/kiosk_set_do.sh:$(TARGET_COPY_OUT_SYSTEM)/bin/kiosk_set_do.sh

BOARD_SEPOLICY_DIRS += \
    device/asus/tinker_board_3/sepolicy/led

# Touch
PRODUCT_COPY_FILES += \
    device/asus/tinker_board_3/touch/fts_ts.idc:$(TARGET_COPY_OUT_SYSTEM)/usr/idc/fts_ts.idc

BOARD_SEPOLICY_DIRS += \
    device/asus/tinker_board_3/sepolicy/ppid

BOARD_SEPOLICY_DIRS += \
    device/asus/tinker_board_3/sepolicy/tty
