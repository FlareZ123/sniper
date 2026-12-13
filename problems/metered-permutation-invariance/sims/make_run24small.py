#!/usr/bin/env python3
"""Generate the exact 16-bit storage variant of the frozen run24.cpp."""
import pathlib,sys
src=pathlib.Path(sys.argv[1]).read_text()
replacements=[
 ('constexpr I CAP=1000000000, INF=INT64_MAX;', 'using V=int16_t; constexpr I CAP=32760, INF=INT64_MAX;'),
 ('vector<vector<int32_t>> v','vector<vector<V>> v'),
 ('int32_t far[BMAX],run[BMAX]','V far[BMAX],run[BMAX]'),
 ('int32_t lo[LMAX][BMAX]','V lo[LMAX][BMAX]'),
 ('size*sizeof(int32_t)','size*sizeof(V)'),
]
for a,b in replacements:
 assert src.count(a)==1,(a,src.count(a))
 src=src.replace(a,b)
pathlib.Path(sys.argv[2]).write_text(src)
