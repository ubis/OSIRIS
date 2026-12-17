################################################################################
#
# ubox
#
################################################################################

UBOX_VERSION = e3465c530454c6937ac468ab0d0cd9cfd0f5ad6f
UBOX_SITE = https://git.openwrt.org/project/ubox.git
UBOX_SITE_METHOD = git
UBOX_LICENSE = GPL-2.0
UBOX_DEPENDENCIES = libubox ubus json-c udebug

# only logd and logread: the other tools want uci, and the kernel has no
# modules for kmodloader. CMake looks for uci.h on every target, so point
# it at a directory that exists.
UBOX_CONF_OPTS = -Duci_include_dir=$(STAGING_DIR)/usr/include
UBOX_MAKE_OPTS = logd logread

define UBOX_INSTALL_TARGET_CMDS
	$(INSTALL) -D -m 0755 $(UBOX_BUILDDIR)/logd $(TARGET_DIR)/sbin/logd
	$(INSTALL) -D -m 0755 $(UBOX_BUILDDIR)/logread $(TARGET_DIR)/sbin/logread
endef

$(eval $(cmake-package))
