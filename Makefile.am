SUBDIRS = . audio gfx m4 maps pixmaps po scripts 

pkgdatadir = $(gamedatadir)

pkgdata_DATA = gamename.txt achievements.data character.data mapengine.data quest.data audio.data

desktopdir = $(datadir)/applications
dist_desktop_DATA = wastesedge.desktop

EXTRA_DIST = config.rpath mkinstalldirs  config.rpath  $(pkgdata_DATA) PLAYING autogen.sh ABOUT-NLS \
	debian/README.debian debian/adonthell-wastesedge.6 debian/changelog \
	debian/control debian/copyright debian/dirs debian/rules debian/menu \
	debian/compat debian/docs wastesedge.spec.in wastesedge.spec wastesedge.desktop.in \
	win32/COPYING win32/PLAYING.txt win32/make_msi.sh win32/README.txt \
	win32/wastesedge.ico win32/icon32.bmp win32/wastesedge-x64.wxs \
	osx/Copying.html osx/Install.html osx/Playing.html osx/ReadMe.html \
	osx/adonthell.icns make_bundle.sh make_windows_pkg.sh

bin_SCRIPTS = adonthell-wastesedge

CLEANFILES = $(bin_SCRIPTS)

# -- clean game directory before installing
install-exec-local:
	rm -Rf $(DESTDIR)$(gamedatadir)

adonthell-wastesedge: Makefile
	echo "#!/bin/sh" > adonthell-wastesedge
	echo "$(adonthell_binary) wastesedge" | sed 's/.*\///' >> adonthell-wastesedge
	
# -- make sure the data directory gets deleted
uninstall-local:
	rm -rf $(DESTDIR)$(gamedatadir)


ACLOCAL_AMFLAGS = -I m4
