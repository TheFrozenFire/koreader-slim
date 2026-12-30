KOBO_DIR = $(PLATFORM_DIR)/kobo
KOBO_PACKAGE = koreader-$(DIST)$(KODEDUG_SUFFIX)-$(VERSION).zip

define UPDATE_PATH_EXCLUDES +=
$(filter-out tools/kobo%,$(wildcard tools/*))
fonts/noto/NotoSansCJKsc-Regular.otf
dropbear
dbclient
scp
sftp-server
libs/libkoreader-djvu.so
libs/libkoreader-djvu.so.dbg
data/tessdata
endef

update-prepare: all
	# ensure that the binaries were built for ARM
	file --dereference $(INSTALL_DIR)/koreader/luajit | grep ARM
	# Kobo launching scripts
	$(SYMLINK) $(KOBO_DIR)/koreader.png $(INSTALL_DIR)/
	$(SYMLINK) $(KOBO_DIR)/*.sh $(INSTALL_DIR)/koreader/
	rm -f $(INSTALL_DIR)/koreader/libs/libkoreader-djvu.so $(INSTALL_DIR)/koreader/libs/libkoreader-djvu.so.dbg
	rm -rf $(INSTALL_DIR)/koreader/data/tessdata

update-zip: update-prepare
	$(strip $(call mkupdate,--manifest-transform=/^koreader\.png$$/d $(KOBO_PACKAGE))) koreader.png

update: update-zip
