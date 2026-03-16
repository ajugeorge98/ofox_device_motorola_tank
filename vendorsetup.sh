# OrangeFox mandatory variables
export ALLOW_MISSING_DEPENDENCIES=true
export FOX_BUILD_DEVICE="tank"
export LC_ALL="C"

# OrangeFox specific build variables
export OF_MAINTAINER="AJU_GEORGE_98"
export OF_SCREEN_H=2712
export OF_SCREEN_W=1220
export FOX_AB_DEVICE=1
export FOX_VIRTUAL_AB_DEVICE=1
export FOX_VANILLA_BUILD=1
export OF_DEVICE_WITHOUT_PERSIST=1
export OF_QUICK_BACKUP_LIST="/boot;/data;/system_image;/vendor_image;"
export OF_DEFAULT_KEYMASTER_VERSION=4.1

# Device Identifiers for zip installer
export FOX_TARGET_DEVICES="tank,msi"

# Versioning (Use numbers only for Patch Version)
export FOX_MAINTAINER_PATCH_VERSION="1"

# Building tips from the guide
export OF_FORCE_PREBUILT_KERNEL=1
export OF_USE_LZMA_COMPRESSION=1
