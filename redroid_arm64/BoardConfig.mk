# arm64 emulator specific definitions
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_VARIANT := generic
TARGET_CPU_ABI := arm64-v8a

TARGET_2ND_ARCH := arm
TARGET_2ND_CPU_ABI := armeabi-v7a
TARGET_2ND_CPU_ABI2 := armeabi
TARGET_2ND_ARCH_VARIANT := armv7-a-neon
TARGET_2ND_CPU_VARIANT := generic

include build/make/target/board/BoardConfigGsiCommon.mk

TARGET_USERIMAGES_SPARSE_EXT_DISABLED := true

BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_VENDORIMAGE_PARTITION_RESERVED_SIZE := 16777216
BOARD_SYSTEMIMAGE_PARTITION_RESERVED_SIZE := 16777216

DEVICE_MANIFEST_FILE += device/redroid/manifest.xml

# Build the Mesa drivers used by ARM servers and development boards.
BOARD_GPU_DRIVERS := kmsro swrast virgl radeonsi nouveau freedreno panfrost v3d vc4
BOARD_MESA3D_VULKAN_DRIVERS := swrast freedreno broadcom virtio

BOARD_VENDOR_SEPOLICY_DIRS += \
    hardware/floral/location/sepolicy/vendor \
    hardware/floral/power/sepolicy/vendor \
    hardware/floral/radio/sepolicy/vendor \
    hardware/floral/sensors/sepolicy/vendor \
    hardware/floral/wifi/sepolicy/vendor

include packages/services/FloralDevice/sepolicy/BoardConfig.mk
include hardware/floral/codec/sepolicy/BoardConfig.mk
