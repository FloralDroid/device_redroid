TARGET_CPU_ABI := x86_64
TARGET_ARCH := x86_64
TARGET_ARCH_VARIANT := x86_64

TARGET_2ND_CPU_ABI := x86
TARGET_2ND_ARCH := x86
TARGET_2ND_ARCH_VARIANT := x86_64

include build/make/target/board/BoardConfigGsiCommon.mk

TARGET_NATIVE_BRIDGE_ARCH := arm64
TARGET_NATIVE_BRIDGE_ARCH_VARIANT := armv8-a
TARGET_NATIVE_BRIDGE_CPU_VARIANT := generic
TARGET_NATIVE_BRIDGE_ABI := arm64-v8a

TARGET_NATIVE_BRIDGE_2ND_ARCH := arm
TARGET_NATIVE_BRIDGE_2ND_ARCH_VARIANT := armv7-a-neon
TARGET_NATIVE_BRIDGE_2ND_CPU_VARIANT := generic
TARGET_NATIVE_BRIDGE_2ND_ABI := armeabi-v7a armeabi

TARGET_USERIMAGES_SPARSE_EXT_DISABLED := true

BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_VENDORIMAGE_PARTITION_RESERVED_SIZE := 16777216
BOARD_SYSTEMIMAGE_PARTITION_RESERVED_SIZE := 16777216

DEVICE_MANIFEST_FILE += device/redroid/manifest.xml

# Build Mesa from source instead of using device/redroid-prebuilts binaries
BOARD_GPU_DRIVERS := swrast virgl radeonsi
BOARD_MESA3D_VULKAN_DRIVERS := swrast intel virtio

BOARD_VENDOR_SEPOLICY_DIRS += \
    hardware/floral/location/sepolicy/vendor \
    hardware/floral/power/sepolicy/vendor \
    hardware/floral/radio/sepolicy/vendor \
    hardware/floral/sensors/sepolicy/vendor \
    hardware/floral/wifi/sepolicy/vendor

include packages/services/FloralDevice/sepolicy/BoardConfig.mk
include hardware/floral/codec/sepolicy/BoardConfig.mk
