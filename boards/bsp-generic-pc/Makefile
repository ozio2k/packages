#
# OpenMANET Universal: board support for generic x86-64 and ARMv8 computers.
# SPDX-License-Identifier: GPL-2.0-only
#
include $(TOPDIR)/rules.mk

PKG_NAME:=bsp-generic-pc
PKG_RELEASE=5
PKG_VERSION:=1.0

PKG_LICENSE:=GPL-2.0-only
PKG_MAINTAINER:=OpenMANET Universal

include $(INCLUDE_DIR)/package.mk

define Package/bsp-generic-pc
	SECTION:=utils
	CATEGORY:=OpenMANET
	SUBMENU:=Boards
	TITLE:=OpenMANET generic PC (x86-64 / ARMv8) board support package
	DEPENDS:=@(TARGET_x86_64||TARGET_armsr_armv8) +bsp-common +gpsd +usbutils
endef

define Package/bsp-generic-pc/description
Board support for running OpenMANET on generic x86-64 and ARMv8 (armsr)
computers with a USB-attached Morse Micro MM8108 HaLow radio.
Sets a stable board ID for openmanetd and disables the Morse SDIO chip-reset
service, which would otherwise unbind the computer's SD card reader.
Points gpsd at a USB GNSS receiver (/dev/ttyACM0) instead of the Raspberry Pi
HAT UART, which on ARMv8 machines is usually the serial console.
Provides omu-bcf, which installs the Gateworks GW16170 board file from
Gateworks on the device (it is not shipped in distributed images).
endef

define Build/Compile
endef

define Package/bsp-generic-pc/install
	$(INSTALL_DIR) $(1)/etc/board.d
	$(INSTALL_BIN) ./files/board.d/* $(1)/etc/board.d/
	$(INSTALL_DIR) $(1)/etc/init.d
	$(INSTALL_BIN) ./files/etc/init.d/* $(1)/etc/init.d/
	$(INSTALL_DIR) $(1)/usr/sbin
	$(INSTALL_BIN) ./files/usr/sbin/omu-halow-diag $(1)/usr/sbin/
	$(INSTALL_DIR) $(1)/etc/uci-defaults
	$(INSTALL_BIN) ./files/uci-defaults/90-omu-gpsd $(1)/etc/uci-defaults/
	$(INSTALL_BIN) ./files/usr/sbin/omu-bcf $(1)/usr/sbin/
	$(INSTALL_DIR) $(1)/etc/profile.d
	$(INSTALL_DATA) ./files/etc/profile.d/omu-bcf.sh $(1)/etc/profile.d/
	$(INSTALL_DIR) $(1)/lib/upgrade/keep.d
	$(INSTALL_DATA) ./files/lib/upgrade/keep.d/omu-bcf $(1)/lib/upgrade/keep.d/
endef

$(eval $(call BuildPackage,bsp-generic-pc))
