pkgdatadir = $(gamedatadir)/scripts/schedules/mapcharacters

if COMPILE_SCRIPTS
scripts = *.pyc
all:
	$(adonthell_binary) -c
else
scripts = *.py
endif

nodist_pkgdata_DATA = $(scripts)

EXTRA_DIST = alek.py erek.py frostbloom.py janesta.py jelom.py bjarn.py \
	keyboard_control.py oliver.py orloth.py sarin.py silverhair.py \
	talan.py tristan.py fellnir.py to_cellar.py lucia.py intro.py \
	extro.py __init__.py schedule.py

*.pyc : *.py

CLEANFILES = *.pyc
