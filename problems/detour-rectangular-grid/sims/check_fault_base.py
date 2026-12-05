#!/usr/bin/env python3
"""Independent, search-free verification of positive path witnesses and coverage."""
from itertools import permutations, product, combinations
from collections import defaultdict
import sys

def geometry(d):
    n = 3**d
    co = [tuple(i//3**j % 3 for j in range(d)) for i in range(n)]
    colors = [sum(v)%2 for v in co]
    syms = []
    for p in permutations(range(d)):
        for flips in product((False, True), repeat=d):
            syms.append(tuple(sum((2-v[p[j]] if flips[j] else v[p[j]])*3**j for j in range(d)) for v in co))
    edges = {tuple(sorted((i, j))) for i,j in combinations(range(n),2) if sum(abs(x-y) for x,y in zip(co[i],co[j]))==1}
    return n, colors, syms, edges

geo = {d: geometry(d) for d in (3,4)}
cases = [(3,0,-1),(3,12,-1),(4,40,-1),(3,0,1),(3,3,4),(3,12,13)]
expected = {(3,0,-1):73,(3,12,-1):61,(4,40,-1):37,(3,0,1):198,(3,3,4):198,(3,12,13):69}
covered, rows = defaultdict(set), defaultdict(int)
for line in sys.stdin:
    d,f,h,x,y,*path = map(int,line.split())
    case = d,f,h
    assert case in expected and x<y
    n,col,syms,edges = geo[d]
    vertex_fault = h<0
    alive = set(range(n)) - ({f} if vertex_fault else set())
    assert len(path)==len(set(path)) and set(path)<=alive and (path[0],path[-1])==(x,y)
    assert all(tuple(sorted((u,v))) in edges and (vertex_fault or {u,v}!={f,h}) for u,v in zip(path,path[1:]))
    a,b = (sum(col[v]==c for v in alive) for c in (0,1))
    if col[x]!=col[y]: opt=2*min(a,b)
    elif col[x]==0: opt=2*min(a-1,b)+1
    else: opt=2*min(a,b-1)+1
    assert len(path)==opt, (case,x,y,len(path),opt)
    orbit = {tuple(sorted((s[x],s[y]))) for s in syms if (s[f]==f if vertex_fault else {s[f],s[h]}=={f,h})}
    assert not covered[case]&orbit, (case,x,y)
    covered[case].update(orbit); rows[case]+=1
for case in cases:
    d,f,h=case; n,col,syms,edges=geo[d]
    alive = set(range(n))-({f} if h<0 else set())
    assert covered[case]==set(combinations(sorted(alive),2))
    assert rows[case]==expected[case]
    print(case, 'witnesses', rows[case], 'covered endpoint pairs', len(covered[case]))
# The listed 3D fault representatives cover every relevant fault, not just endpoint pairs.
n,col,syms,edges=geo[3]
assert {s[f] for s in syms for f in (0,12)}=={v for v in range(n) if col[v]==0}
assert {tuple(sorted((s[f],s[h]))) for s in syms for f,h in ((0,1),(3,4),(12,13))}==edges
print('PASS',sum(rows.values()),'positive witnesses, exact orbit coverage')
