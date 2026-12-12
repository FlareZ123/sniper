#!/bin/sh
set -eu
# Run beside the previously published overlap48.py, level 3 generator.
lean --error=hasSorry -o StreamOverlap48.olean -c StreamOverlap48.c StreamOverlap48.lean
leanc -O3 -o streamOverlap48 StreamOverlap48.c
python3 overlap48.py 0 8 m0c8.cnf --level 3
printf '%s  %s\n' f20e1d13d78cb6692148824c67f94f64188f905263fb874a261325345aeccd71 m0c8.cnf | sha256sum -c -
status=0; cadical --lrat --binary m0c8.cnf m0c8.lrat > m0c8.log || status=$?
test "$status" = 20
./streamOverlap48 m0c8.cnf m0c8.lrat
