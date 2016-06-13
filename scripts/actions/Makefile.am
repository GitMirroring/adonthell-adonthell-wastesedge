pkgdatadir = $(gamedatadir)/scripts/actions

if COMPILE_SCRIPTS
scripts = *.pyc
all:
	$(adonthell_binary) -c
else
scripts = *.py
endif

nodist_pkgdata_DATA = $(scripts)

EXTRA_DIST = talk.py __init__.py

*.pyc : *.py

CLEANFILES = *.pyc
