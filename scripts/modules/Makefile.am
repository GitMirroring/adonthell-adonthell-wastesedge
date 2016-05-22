pkgdatadir = $(gamedatadir)/scripts/modules

pkgdata_DATA = *.pyc

EXTRA_DIST = \
	achievement_screen.py \
	character_screen.py \
	console.py \
	events.py \
	intro.py \
	main_menu.py \
	option_screen.py \
	player_text.py \
	__init__.py

all:
	$(adonthell_binary) -c

*.pyc: *.py

CLEANFILES = *.pyc
