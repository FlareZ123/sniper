#!/usr/bin/env python3
"""Exact strategy, graph relabelling and dual-certificate checks; no optimizer."""
from itertools import combinations as C
from pathlib import Path
import re

ROOT = Path(__file__).parent
source = (ROOT / 'WindmillFive2.lean').read_text()
rows = re.search(r'def tab10.*?#\[(.*?)\n\]', source, re.S)[1]
tables = [list(map(int, t.split(','))) for t in re.findall(r'#\[([\d,]+)\]', rows)]
contexts = list(C(range(1, 10), 3))
assert len(tables) == 2 and all(len(t) == 84 for t in tables)
lookup = [dict(zip(contexts, t)) for t in tables]
assert all(v in range(1, 10) and v not in c for tab in lookup for c, v in tab.items())
def hit(s, x, t):
    return any((x + lookup[s][tuple(sorted((v-x)%10 for v in t if v != u))])%10 == u for u in t)
checks = 0
for x,y in C(range(10), 2):
    d = min((y-x)%10, (x-y)%10)
    s = 0 if d <= 2 else 1
    for t in C([v for v in range(10) if v not in (x,y)], 4):
        assert hit(s, x, t) or hit(s, y, t)
        checks += 1
assert checks == 3150
# Check both blades independently for all pair/tuple combinations, and coverage.
all_checks = 0
for x,y in C(range(10), 2):
    separated = [True, True]
    for t in C([v for v in range(10) if v not in (x,y)], 4):
        for s in range(2):
            separated[s] &= hit(s,x,t) or hit(s,y,t)
            all_checks += 1
    assert any(separated)
assert all_checks == 6300
maps = [
 (7306781818395296,[0,1,2,3,4,5,6,7,8,9,10]),
 (16711207531013700,[4,2,5,0,6,9,7,1,3,8,10]),
 (21720982772646124,[2,1,4,3,5,0,6,8,9,7,10]),
 (23912966726526880,[5,0,3,4,6,1,2,9,10,7,8]),
 (25239769385187920,[5,3,0,4,1,6,8,2,9,10,7]),
 (27564062388089601,[2,5,0,4,6,9,1,3,8,10,7]),
 (28619074734443014,[2,1,5,0,6,4,3,9,10,8,7]),
 (32517187043903532,[1,3,2,5,0,6,9,10,8,4,7]),
]
mask = lambda t: sum(1 << v for v in t)
triangles = set(map(int,re.search(r'def triangles : List Nat := \[([\d,]+)\]',source)[1].split(',')))
V = tuple(range(11))
for graph,p in maps:
    assert sorted(p) == list(V)
    edge = lambda u,v: (graph >> (max(u,v)*(max(u,v)-1)//2+min(u,v))) & 1
    red = {mask(p[v] for v in t) for t in C(V,3) if all(edge(u,v) for u,v in C(t,2))}
    assert red == triangles
    assert all(0 < sum(edge(u,v) for u,v in C(t,2)) < 6 for t in C(V,4))
    for S in C(V,7):
        for b in (0,1):
            assert any(all(edge(u,v)==b for u,v in C(t,2)) for t in C(S,3))
# Optional: compare an actual C++ enumeration's output.
import sys
if len(sys.argv)>1:
    assert list(map(int,Path(sys.argv[1]).read_text().split())) == [g for g,_ in maps]
hub = int(re.search(r'def hubNeg : Nat := (0x[0-9a-f]+)', source)[1],16)
low = [int(x,16) for x in re.findall(r'0x[0-9a-f]+',re.search(r'def lowPos.*?#\[(.*?)\n\]',source,re.S)[1])]
def w(x,t):
    return -(hub>>t&1) if x==0 else (low[x-1]>>t&1) if x<=5 else 1
W = sum(w(x,mask(t)) for t in C(V,4) for x in V if x not in t)
A = sum(min(sum(w(x,mask(t)) for x in V if d>>x&1) for d in triangles if not d&mask(t)) for t in C(V,4))
B = sum(min(w(x,mask(c)|(1<<v)) for v in V if v!=x and v not in c) for x in V for c in C([v for v in V if v!=x],3))
assert (W,A,B)==(1005,505,505) and W<A+B
print('PASS: 6300 pair/tuple checks, eight graph maps, integer contradiction',W,A,B)
