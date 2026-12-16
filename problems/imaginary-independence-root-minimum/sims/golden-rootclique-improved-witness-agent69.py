#!/usr/bin/env python3
"""Check explicit rooted-clique witnesses without any ratio library or numerical solver."""
from fractions import Fraction as F
from importlib.machinery import SourceFileLoader
from pathlib import Path
C=SourceFileLoader('rootclique',str(Path(__file__).with_name('golden-rootclique-check-agent69.py'))).load_module()
# multiplicity, gadget size, denominator, numerator (constant through cubic), graph B, subset A
W8='''500 8 625 -176 256 -69 99 0 0
1 7 929 176 -498 58 -143 32732 1
9 7 929 404 -3 -78 -96 32732 7
8 8 4645 2727 -717 -62 -648 1308456 31
42 8 1515 627 -1388 403 -487 2057760 35
42 8 1515 864 -1816 536 -659 1009200 99
54 8 1515 692 -2053 448 -792 2057760 102
10 8 1189 1135 -897 593 -124 2094904 115
8 8 1189 388 -821 275 -254 2094904 17
24 8 1189 884 -1037 553 -260 2094904 113
12 8 543 411 -157 11 -2 2097084 59
72 8 543 203 -4 -32 -60 2097084 7'''
W9='''1 3 5 2 -6 1 -2 0 0
1 7 125 -55 16 -22 6 0 0
5 8 625 -176 256 -69 99 0 0
1 8 25 11 -4 0 -2 2097150 7
20 9 625 -56 312 -21 120 0 0
2 9 109 36 -1 -4 -12 268435324 7
1 9 545 185 -317 40 -98 129472096 77
5 8 1515 283 -1862 227 -753 2057760 98
1 8 1515 1312 -1598 683 -477 1009200 103'''
for cap,n,raw in [(8,6246,W8),(9,313,W9)]:
 rows=[tuple(map(int,l.split())) for l in raw.splitlines()]
 for m,*r in rows:
  assert m>0 and r[0]<=cap
  C.verify_row(r)
  assert C.polys(r[0]-1,r[-2])[-1]!=(0,0,0,0)
 assert sum(r[0]*r[1] for r in rows)==n
 assert tuple(sum(F(r[0]*r[i+3],r[2]) for r in rows) for i in range(4))==C.T
 print('verified cap',cap,'order',n,'distinct gadget rows',len(rows))
