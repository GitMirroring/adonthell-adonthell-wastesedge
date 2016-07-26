SUBDIRS = dialogues game_events modules schedules actions

pkgdatadir = $(gamedatadir)/scripts

if COMPILE_SCRIPTS
scripts = *.pyc
all:
	$(adonthell_binary) -c
else
scripts = *.py
endif

nodist_pkgdata_DATA = $(scripts)

EXTRA_DIST = init.py

*.pyc : *.py

CLEANFILES = *.pyc
