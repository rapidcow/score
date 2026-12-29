.PHONY: all
.SUFFIXES: .ly .pdf

all: tomt/key/d-min/del-giorno.pdf tomt/key/d-maj/song.pdf

.ly.pdf:
	src=$<; \
	cd "$$(dirname $${src})" && lilypond "$$(basename $${src})"
