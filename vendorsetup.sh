#
# OrangeFox Recovery build variables for Realme C51s (RMX3765 / RE5C51)
#

FDEVICE="RE5C51"

fox_get_target_device() {
    local chkdev=$(echo "$BASH_SOURCE" | grep -w "$FDEVICE")
    if [ -n "$chkdev" ]; then
        FOX_BUILD_DEVICE="$FDEVICE"
    else
        chkdev=$(set | grep BASH_ARGV | grep -w "$FDEVICE")
        [ -n "$chkdev" ] && FOX_BUILD_DEVICE="$FDEVICE"
    fi
}

if [ -z "$1" -a -z "$FOX_BUILD_DEVICE" ]; then
    fox_get_target_device
fi

if [ "$1" = "$FDEVICE" -o "$FOX_BUILD_DEVICE" = "$FDEVICE" ]; then
    export TW_DEFAULT_LANGUAGE="en"
    export LC_ALL="C"
    export ALLOW_MISSING_DEPENDENCIES=true

    # Device & A/B settings
    export FOX_AB_DEVICE=1
    export FOX_VIRTUAL_AB_DEVICE=1
    export OF_AB_DEVICE_WITH_RECOVERY_PARTITION=0
    export FOX_RECOVERY_VENDOR_BOOT_PARTITION="/dev/block/by-name/vendor_boot"
    export FOX_RECOVERY_BOOT_PARTITION="/dev/block/by-name/boot"
    export OF_TARGET_DEVICES="RE5C51,RMX3765"

    # Display settings (720x1600 IPS LCD, 20:9 aspect ratio)
    export OF_SCREEN_H=1600
    export OF_STATUS_H=80
    export OF_STATUS_INDENT_LEFT=48
    export OF_STATUS_INDENT_RIGHT=48
    export OF_CLOCK_POS=1
    export OF_HIDE_NOTCH=1
    export OF_ALLOW_DISABLE_NAVBAR=0

    # Flashlight / LED (disable if path unverified)
    export OF_FLASHLIGHT_ENABLE=0

    # Features & Tools
    export FOX_USE_BASH_SHELL=1
    export FOX_ASH_IS_BASH=1
    export FOX_USE_TAR_BINARY=1
    export FOX_USE_SED_BINARY=1
    export FOX_USE_XZ_UTILS=1
    export FOX_USE_ZSTD_BINARY=1
    export FOX_ENABLE_APP_MANAGER=1
    export FOX_DELETE_AROMAFM=1

    # AVB & Treble
    export OF_SUPPORT_VBMETA_AVB2_PATCHING=1
    export OF_PATCH_AVB20=1
    export OF_NO_TREBLE_COMPATIBILITY_CHECK=1
    export OF_NO_MIUI_PATCH_WARNING=1
    export OF_DONT_PATCH_ENCRYPTED_DEVICE=1
    export OF_SKIP_MULTIUSER_FOLDERS_BACKUP=1

    # Build info
    export OF_MAINTAINER="Community"
    export FOX_VERSION="R11.1_1"
    export FOX_BUILD_TYPE="Unofficial"
    export FOX_VARIANT="A15"

    # Avoid build errors on minimal manifest
    export OF_DISABLE_MIUI_SPECIFIC_FEATURES=1
    export OF_QUICK_BACKUP_LIST="/boot;/vendor_boot;/init_boot;/dtbo;/vbmeta;"
fi
