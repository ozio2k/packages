#
# Copyright 2026 Gateworks
#
# This is free software, licensed under the 3-Clause BSD License.
# See /LICENSE for more information.
#
include $(TOPDIR)/rules.mk

PKG_NAME:=mm8108-firmware
PKG_RELEASE=3
PKG_CONFIG_DEPENDS:=CONFIG_MM8108_FIRMWARE_GW_BCF

PKG_VERSION:=2.0.0

PKG_SOURCE_VERSION:=mm8108-$(PKG_VERSION)
PKG_SOURCE_URL:=https://github.com/MorseMicro/morse-firmware.git
PKG_SOURCE:=$(PKG_NAME)-$(PKG_SOURCE_VERSION).tar.zst
PKG_MIRROR_HASH:=7ac4343d8d5c641cd56407d4eb8c4b77c6b16e65e56eccb0658c88f494396c52
PKG_SOURCE_PROTO:=git

PKG_MAINTAINER:=OpenMANET
PKG_BUILD_PARALLEL:=1

RSTRIP:=:

include $(INCLUDE_DIR)/kernel.mk
include $(INCLUDE_DIR)/package.mk

define Package/mm8108-firmware
  SECTION:=firmware
  CATEGORY:=Firmware
  URL:=$(PKG_SOURCE_URL)
  TITLE:=Morse Micro mm8108 WIFI HaLow firmware
endef

define Package/mm8108-firmware/config
config MM8108_FIRMWARE_GW_BCF
	bool "Include the Gateworks GW16170 board file (bcf_mm8108_m20_us.bin)"
	depends on PACKAGE_mm8108-firmware
	default y
	help
	  Board configuration file for the Gateworks GW16170 (board type 0808).
	  Gateworks publishes it without stated redistribution terms. Say N for
	  images that will be distributed; the user then installs the file
	  from Gateworks on the device.
endef

define Build/Compile
endef

define Package/mm8108-firmware/install
	$(INSTALL_DIR) $(1)/lib/firmware/morse
	$(INSTALL_DATA) $(PKG_BUILD_DIR)/firmware/mm8108b2-rl.bin $(1)/lib/firmware/morse
	# Gateworks GW16170 board file. Its redistribution terms are not stated by
	# Gateworks, so builds meant for distribution can leave it out
	# (CONFIG_MM8108_FIRMWARE_GW_BCF=n); the link below then waits for the user
	# to fetch the file from Gateworks (omu-bcf on generic boards).
	$(if $(CONFIG_MM8108_FIRMWARE_GW_BCF),$(INSTALL_DATA) ./files/bcf_mm8108_m20_us.bin $(1)/lib/firmware/morse)
	ln -s bcf_mm8108_m20_us.bin $(1)/lib/firmware/morse/bcf_boardtype_0808.bin
	# The Morse Micro Binary Distribution License Agreement requires a copy
	# of the agreement to accompany redistributed firmware.
	$(INSTALL_DIR) $(1)/usr/share/licenses/mm8108-firmware
	$(INSTALL_DATA) $(PKG_BUILD_DIR)/firmware/LICENSE $(1)/usr/share/licenses/mm8108-firmware/LICENSE
	$(INSTALL_DATA) $(PKG_BUILD_DIR)/WHENCE.md $(1)/usr/share/licenses/mm8108-firmware/WHENCE.md
	# The generic BCF set (bcf/morsemicro/*) is intentionally NOT copied
	# here: morse-board-config owns /lib/firmware/morse/bcf_* and installs
	# the full set from the same morse-firmware.git tag (mm8108-2.0.0),
	# so copying it here duplicates byte-identical files and clashes in
	# opkg. This package ships only the chip firmware and its own
	# board-specific BCF (boardtype 0808) that morse-board-config lacks.
endef

$(eval $(call BuildPackage,mm8108-firmware))
