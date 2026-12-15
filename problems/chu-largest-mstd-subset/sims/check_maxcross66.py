#!/usr/bin/env python3
"""Validate the exact diagonal and triangular coefficients, plus direct census."""
import sys
from math import comb
from pathlib import Path
from collections import defaultdict

def read(path):
    d=defaultdict(int)
    for l in Path(path).read_text().splitlines():
        h,j,e,c=map(int,l.split(','))
        assert 7<=j<=h<=22 and 1<=e<=h and c>0 and (h,j,e) not in d
        d[h,j,e]=c
    return d

rows=[
 [4],[64,2],[774,40],[8394,552],[86230,6548],[859074,71800],
 [8399298,751740,2],[81128528,7643020,60],[777223686,76193610,1132],
 [7403698156,749219960,17234,12],[70242161912,7294682836,231804,474],
 [664478108308,70507212036,2878592,11088],
 [6272454654348,677754534538,33831026,200764,2],
 [59116902453940,6487564750624,382067314,3115192,88],
 [556519260168118,61897016611900,4187809408,43610166,2256],
 [5234486914055008,589034590798348,44857081500,567519246,44196,2]]
main,direct=map(read,sys.argv[1:3])
assert main and direct and {h for h,j,e in main}==set(range(7,23))
assert {h for h,j,e in direct}==set(range(7,17))
assert dict(direct)=={k:v for k,v in main.items() if k[0]<=16}
for h in range(7,23):
    for e in range(1,h+1):
        row=rows[h-7]
        assert main[h,h,e]==(row[e-1] if e<=len(row) else 0),(h,e)
        for j in range(7,h):
            assert main[h,j,e]==sum(main[j,t,e]*comb(4*(h-j),j-t) for t in range(7,j+1)),(h,j,e)
print('PASS: 16 diagonal vectors, all triangular polynomial coefficients, independent direct census through h=16')
