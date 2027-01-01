#
# OrangeFox build environment for HuaRuiAn Q20 / PF135 (MT8788, Android 11, A/B)
#
FDEVICE="q20"

fox_get_target_device() {
local chkdev=$(echo "$BASH_SOURCE" | grep -w $FDEVICE)
   if [ -n "$chkdev" ]; then
      FOX_BUILD_DEVICE="$FDEVICE"
   else
      chkdev=$(set | grep BASH_ARGV | grep -w $FDEVICE)
      [ -n "$chkdev" ] && FOX_BUILD_DEVICE="$FDEVICE"
   fi
}

if [ -z "$1" -a -z "$FOX_BUILD_DEVICE" ]; then
   fox_get_target_device
fi

if [ "$1" = "$FDEVICE" -o "$FOX_BUILD_DEVICE" = "$FDEVICE" ]; then
	export FOX_BUILD_DEVICE="$FDEVICE"
	export LC_ALL="C"
	export ALLOW_MISSING_DEPENDENCIES=true
	export TW_DEFAULT_LANGUAGE="zh_CN"

	# Device identity
	export OF_DEVICE_NAME="HuaRuiAn Q20"
	export OF_PRODUCT="Q20"
	export TARGET_DEVICE_ALT="Q20,PF135,tb8788p1_64_bsp"

	# Kernel / boot image is A/B boot-as-recovery
	export FOX_RECOVERY_SYSTEM_PARTITION="/dev/block/mapper/system"
	export FOX_RECOVERY_VENDOR_PARTITION="/dev/block/mapper/vendor"

	# No decryption: /data uses FBE with TrustKernel TEE (keymaster 4.0)
	export OF_DONT_PATCH_ENCRYPTED_DEVICE=1
	export OF_NO_TREBLE_COMPATIBILITY_CHECK=1

	# AVB / patching
	export OF_USE_MAGISKBOOT_FOR_ALL_PATCHES=1
	export OF_PATCH_AVB20=1
	export OF_PATCH_VBMETA_FLAG="1"
	export OF_NO_MIUI_PATCH_WARNING=1
	export OF_KEEP_DM_VERITY=1

	# Keep the image small enough for the 32 MB boot_a slot
	export OF_ENABLE_LPTOOLS=0
	export FOX_ENABLE_APP_MANAGER=0
	export FOX_DELETE_AROMAFM=1
	export OF_USE_GREEN_LED=0

	# Backup list
	export OF_QUICK_BACKUP_LIST="/boot;/data;"

	# UI (10.1" 1200x1920 portrait panel, WUXGA)
	export OF_SCREEN_H=1920
	export OF_STATUS_H=100
	export OF_STATUS_INDENT_LEFT=48
	export OF_STATUS_INDENT_RIGHT=48
	export OF_CLOCK_POS=1

	# Maximum permissible splash image size (KB)
	export OF_SPLASH_MAX_SIZE=130

	if [ -n "$FOX_BUILD_LOG_FILE" -a -f "$FOX_BUILD_LOG_FILE" ]; then
	   export | grep "FOX" >> $FOX_BUILD_LOG_FILE
	   export | grep "OF_" >> $FOX_BUILD_LOG_FILE
	   export | grep "TARGET_" >> $FOX_BUILD_LOG_FILE
	   export | grep "TW_" >> $FOX_BUILD_LOG_FILE
	fi
fi
