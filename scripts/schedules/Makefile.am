SUBDIRS = audio mapcharacters mapviews

pkgdatadir = $(gamedatadir)/scripts/schedules

if COMPILE_SCRIPTS
scripts = *.pyc
all:
	$(adonthell_binary) -c
else
scripts = *.py
endif

nodist_pkgdata_DATA = $(scripts)

EXTRA_DIST = control.py __init__.py

*.pyc : *.py

CLEANFILES = *.pyc
