#
# Copyright (c) 2020 Rockchip Electronics Co., Ltd
#
LOCAL_PATH := device/asus/tinker_board_3

# Set system properties identifying the chipset
#PRODUCT_VENDOR_PROPERTIES += ro.soc.model=RK3566
# GPU Profiling
PRODUCT_VENDOR_PROPERTIES += graphics.gpu.profiler.support=true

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
    $(LOCAL_PATH)/init.rk356x.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init.rk356x.rc \
    $(LOCAL_PATH)/wake_lock_filter.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/wake_lock_filter.xml \
    $(LOCAL_PATH)/package_performance.xml:$(TARGET_COPY_OUT_ODM)/etc/package_performance.xml \
    $(LOCAL_PATH)/Tinker_Board_3/media_profiles_default.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_profiles_V1_0.xml\

PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.opengles.aep.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.opengles.aep.xml

# copy xml files for Vulkan features.
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.vulkan.compute-0.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.vulkan.compute-0.xml \
    frameworks/native/data/etc/android.hardware.vulkan.level-0.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.vulkan.level-0.xml \
    frameworks/native/data/etc/android.hardware.vulkan.level-1.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.vulkan.level-1.xml \
    frameworks/native/data/etc/android.hardware.vulkan.version-1_0_3.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.vulkan.version-1_0_3.xml \
    frameworks/native/data/etc/android.hardware.vulkan.version-1_1.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.vulkan.version-1_1.xml \
    frameworks/native/data/etc/android.hardware.vulkan.version-1_3.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.vulkan.version-1_3.xml \
    frameworks/native/data/etc/android.software.vulkan.deqp.level-2019-03-01.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.software.vulkan.deqp.level-2019-03-01.xml \
    frameworks/native/data/etc/android.software.vulkan.deqp.level-2020-03-01.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.software.vulkan.deqp.level-2020-03-01.xml \
    frameworks/native/data/etc/android.software.vulkan.deqp.level-2021-03-01.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.software.vulkan.deqp.level-2021-03-01.xml \
    frameworks/native/data/etc/android.software.vulkan.deqp.level-2022-03-01.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.software.vulkan.deqp.level-2022-03-01.xml \
    frameworks/native/data/etc/android.software.vulkan.deqp.level-2023-03-01.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.software.vulkan.deqp.level-2023-03-01.xml

# Get the long list of APNs
PRODUCT_COPY_FILES += $(LOCAL_PATH)/phone/apns-full-conf.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/apns-conf.xml
PRODUCT_COPY_FILES += $(LOCAL_PATH)/phone/spn-conf.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/spn-conf.xml
PRODUCT_PROPERTY_OVERRIDES += \
    ro.product.ota.host = 192.168.1.1:8888 \
    ro.vendor.sdkversion = $(CURRENT_SDK_VERSION) \
    vendor.gralloc.disable_afbc = 0

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/public.libraries.txt:vendor/etc/public.libraries.txt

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

ifeq ($(strip $(BOARD_AVB_ENABLE)), false)
ifeq ($(strip $(BOARD_USES_AB_IMAGE)), false)
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/recovery.fstab.emmc:recovery/root/system/etc/recovery.fstab.emmc \
    $(LOCAL_PATH)/fstab.rk30board.ramdisk:$(TARGET_COPY_OUT_RAMDISK)/fstab.rk30board \
    $(LOCAL_PATH)/fstab.rk30board.emmc:$(TARGET_COPY_OUT_VENDOR)/etc/fstab.rk30board.emmc \
    $(LOCAL_PATH)/recovery.fstab.sd:recovery/root/system/etc/recovery.fstab.sd \
    $(LOCAL_PATH)/fstab.rk30board.sd:$(TARGET_COPY_OUT_VENDOR)/etc/fstab.rk30board.sd \
    $(LOCAL_PATH)/init.mount_all_early.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init.mount_all.rc
endif
endif


BOARD_SEPOLICY_DIRS += \
    device/asus/tinker_board_3/sepolicy/dtoverlay \
    device/asus/tinker_board_3/sepolicy/AsusDebugger \
    device/asus/tinker_board_3/sepolicy/vendor \
    device/asus/tinker_board_3/sepolicy/media \
    device/asus/tinker_board_3/sepolicy/system

# Include thermal HAL module
BOARD_ROCKCHIP_THERMAL := true
$(call inherit-product, device/rockchip/common/modules/thermal.mk)

ifeq ($(strip $(TARGET_PRODUCT)),Tinker_Board_3N)
ifeq ($(BOARD_BUILD_GKI), true)
# system_post install modules
PRODUCT_COPY_FILES += \
    device/asus/tinker_board_3/rootdir/init.insmod_tinker3n.cfg:$(TARGET_COPY_OUT_VENDOR)/etc/init.insmod_post.cfg

BOARD_VENDOR_KERNEL_MODULES += \
    $(TOPDIR)$(PRODUCT_KERNEL_PATH)/drivers/net/can/rockchip/rockchip_canfd.ko
endif

# Add CAN-utils
PRODUCT_PACKAGES += \
    libcan \
    candump \
    cansend

BOARD_SEPOLICY_DIRS += \
    device/asus/tinker_board_3/sepolicy/pwmfan

endif

# kiosk
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/kiosk/kiosk_set_do.sh:$(TARGET_COPY_OUT_SYSTEM)/bin/kiosk_set_do.sh

# led
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/led/led.sh:$(TARGET_COPY_OUT_VENDOR)/bin/led.sh

BOARD_SEPOLICY_DIRS += \
    device/asus/tinker_board_3/sepolicy/led

# Touch
PRODUCT_COPY_FILES += \
    device/asus/tinker_board_3/touch/fts_ts.idc:$(TARGET_COPY_OUT_SYSTEM)/usr/idc/fts_ts.idc

# ppid
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/ppid/ppid.sh:$(TARGET_COPY_OUT_VENDOR)/bin/ppid.sh

BOARD_SEPOLICY_DIRS += \
    device/asus/tinker_board_3/sepolicy/ppid

# tty
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/tty/tty_init.sh:$(TARGET_COPY_OUT_VENDOR)/bin/tty_init.sh

BOARD_SEPOLICY_DIRS += \
    device/asus/tinker_board_3/sepolicy/tty

ifeq ($(strip $(PRODUCT_ASUS_NAME)), Sanden_VM)
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/Sanden_VM/init.sanden_vm.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.sanden_vm.rc \
    $(LOCAL_PATH)/Sanden_VM/ueventd.sanden_vm.rc:$(TARGET_COPY_OUT_VENDOR)/etc/ueventd.rc \
    $(LOCAL_PATH)/Sanden_VM/init.connectivity.sanden_vm.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init.connectivity.rc
else ifeq ($(strip $(PRODUCT_ASUS_NAME)), Sanden_CM)
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/Sanden_CM/init.sanden_cm.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.sanden_cm.rc \
    $(LOCAL_PATH)/Sanden_CM/ueventd.sanden_cm.rc:$(TARGET_COPY_OUT_VENDOR)/etc/ueventd.rc \
    $(LOCAL_PATH)/Sanden_CM/init.connectivity.sanden_cm.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init.connectivity.rc
else ifeq ($(strip $(PRODUCT_ASUS_NAME)), Tinker_Board_3N)
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/Tinker_Board_3N/init.tinker_board_3n.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.tinker_board_3n.rc \
    $(LOCAL_PATH)/Tinker_Board_3N/ueventd.tinker_board_3n.rc:$(TARGET_COPY_OUT_VENDOR)/etc/ueventd.rc \
    $(LOCAL_PATH)/Tinker_Board_3N/init.connectivity.tinker_board_3n.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init.connectivity.rc
else ifeq ($(strip $(PRODUCT_ASUS_NAME)), Tinker_Board_3)
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/Tinker_Board_3/init.tinker_board_3.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.tinker_board_3.rc \
    $(LOCAL_PATH)/Tinker_Board_3/ueventd.tinker_board_3.rc:$(TARGET_COPY_OUT_VENDOR)/etc/ueventd.rc \
    $(LOCAL_PATH)/Tinker_Board_3/init.connectivity.tinker_board_3.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init.connectivity.rc
else ifeq ($(strip $(PRODUCT_ASUS_NAME)), Tinker_Board_3_RV)
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/Tinker_Board_3_RV/init.tinker_board_3_rv.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.tinker_board_3_rv.rc \
    $(LOCAL_PATH)/Tinker_Board_3_RV/ueventd.tinker_board_3_rv.rc:$(TARGET_COPY_OUT_VENDOR)/etc/ueventd.rc \
    $(LOCAL_PATH)/Tinker_Board_3_RV/init.connectivity.tinker_board_3_rv.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init.connectivity.rc
endif

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/cpu_gpu_utility.sh:$(TARGET_COPY_OUT_VENDOR)/bin/cpu_gpu_utility.sh

