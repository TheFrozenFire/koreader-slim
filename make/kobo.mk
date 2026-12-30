KOBO_DIR = $(PLATFORM_DIR)/kobo
KOBO_PACKAGE = koreader-$(DIST)$(KODEDUG_SUFFIX)-$(VERSION).zip

define UPDATE_PATH_EXCLUDES +=
$(filter-out tools/kobo%,$(wildcard tools/*))
fonts/noto/NotoSansCJKsc-Regular.otf
fonts/noto/NotoNaskhArabic-Bold.ttf
fonts/noto/NotoNaskhArabic-Regular.ttf
fonts/noto/NotoSansArabicUI-Bold.ttf
fonts/noto/NotoSansArabicUI-Regular.ttf
fonts/noto/NotoSansBengaliUI-Bold.ttf
fonts/noto/NotoSansBengaliUI-Regular.ttf
fonts/noto/NotoSansDevanagariUI-Bold.ttf
fonts/noto/NotoSansDevanagariUI-Regular.ttf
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
	# Hyphenation patterns are symlinked into the tree. Replace the link with English only.
	if [ -L $(INSTALL_DIR)/koreader/data/hyph ]; then \
		src=$$(readlink -f $(INSTALL_DIR)/koreader/data/hyph); \
		rm $(INSTALL_DIR)/koreader/data/hyph; \
		mkdir $(INSTALL_DIR)/koreader/data/hyph; \
		cp -a $$src/English_US.pattern $$src/English_GB.pattern $$src/languages.json $(INSTALL_DIR)/koreader/data/hyph/; \
	fi

update-zip: update-prepare
	$(strip $(call mkupdate,--manifest-transform=/^koreader\.png$$/d $(KOBO_PACKAGE))) koreader.png

update: update-zip
