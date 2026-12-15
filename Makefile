.PHONY: all
.SUFFIXES: .ly .pdf

all: tomt/key/d-min/del-giorno.pdf

.ly.pdf:
	src=$<; \
	cd "$$(dirname $${src})" && lilypond "$$(basename $${src})"
