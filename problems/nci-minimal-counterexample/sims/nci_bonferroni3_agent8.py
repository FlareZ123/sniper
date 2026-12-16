#!/usr/bin/env python3
"""Compile exact DP, verify tables, triangle payments and final bounds."""
from fractions import Fraction as Q
from pathlib import Path
from tempfile import TemporaryDirectory
from subprocess import run, check_output
from itertools import combinations
from math import comb

def rows(text):
    return {k:(Q(a),None if b=="-" else Q(b)) for k,a,b in
            (line.split() for line in text.strip().splitlines())}

with TemporaryDirectory() as d:
    exe=Path(d)/"check"
    run(["g++","-O3","-std=c++17",str(Path(__file__).with_suffix(".cpp")),"-o",str(exe)],check=True)
    pair=rows(check_output([str(exe),"2"],text=True))
    triple=rows(check_output([str(exe),"3"],text=True))

assert pair==rows("""00 53/3150 31/1575
01 16213/806400 12907/537600
02 3793/403200 -
11 1313/53760 1053/35840
12 611/53760 -
22 1/180 -""")
assert triple==rows("""000 1783/519750 7268/1126125
001 20922107/4920115200 14575999/1845043200
002 15184919/5535129600 -
011 310059/58572800 7243843/738017280
012 77831207/22140518400 -
022 131123/92252160 -
111 167109/25231360 19557/1576960
112 325667/70963200 -
122 134719/70963200 -
222 157/184320 -""")

for k,(t,s) in triple.items():
    if s is not None:
        assert s-t <= sum(pair["".join(a)][1]-pair["".join(a)][0]
                          for a in combinations(k,2))

P=[Q(2,15),Q(13,80),Q(3,40)]
def bound(key):
    return sum(P[int(i)] for i in key)-sum(pair["".join(i)][0] for i in combinations(key,2))+sum(triple["".join(i)][0] for i in combinations(key,3))

assert bound("0"*9)==Q(76442,86625)<1
assert bound("0"*10)==Q(34229,34650)<1
max8=max((bound("0"*a+"1"*b+"2"*(8-a-b)),a,b,8-a-b)
         for a in range(9) for b in range(9-a))
assert max8==(Q(1334159,1351680),0,8,0) and max8[0]<1
for v in range(24,29):
    budget=28-v
    imin=(3*v-72)//2
    assert budget<max(2,6-imin)
assert 21+35+2+11+9==78
assert 23+40+2+10+2==77
print("PASS: exact pair/triple tables, edge-disjoint triangle payments, 9/10-simple and one-exception bounds, small-core arithmetic")
print("Worst one-exception 8-simple bound:",max8)
