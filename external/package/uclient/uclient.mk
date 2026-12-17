################################################################################
#
# uclient
#
################################################################################

UCLIENT_VERSION = 33d346a888bd55b785b55722373b8ba1708e74f2
UCLIENT_SITE = https://git.openwrt.org/project/uclient.git
UCLIENT_SITE_METHOD = git
UCLIENT_LICENSE = ISC
UCLIENT_DEPENDENCIES = libubox ustream-ssl
UCLIENT_CONF_OPTS = -DBUILD_UCODE=OFF

$(eval $(cmake-package))
