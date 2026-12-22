DEVINFO_NS_VERSION = 1.0
DEVINFO_NS_SITE = $(BR2_EXTERNAL_CONTAINER_PATH)/package/devinfo-ns/src
DEVINFO_NS_SITE_METHOD = local
DEVINFO_NS_LICENSE = GPL-2.0

define DEVINFO_NS_BUILD_CMDS
	$(TARGET_CC) $(TARGET_CFLAGS) $(@D)/test_devinfo.c -o $(@D)/test_devinfo
endef

define DEVINFO_NS_INSTALL_TARGET_CMDS
	$(INSTALL) -D -m 0755 $(@D)/test_devinfo $(TARGET_DIR)/usr/bin/test_devinfo
endef

$(eval $(kernel-module))
$(eval $(generic-package))
