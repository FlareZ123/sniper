#!/usr/bin/env python3
"""Exact all-field seed certificate: signed unit pivots and stellar subdivisions."""
from collections import Counter
from itertools import combinations

def face(s): return tuple(map(int,s))
F=set(map(face,'135 136 158 168 234 237 248 256 258 267 345 368 378 456 468 567 578'.split()))
def incidence(F):return Counter(e for t in F for e in combinations(t,2))
E=incidence(F)
assert len(F)==17 and len(E)==24
assert Counter(E.values())=={2:21,3:3}
assert set(combinations(range(1,9),2))-set(E)==set(map(face,'12 14 17 47'.split()))
assert set(combinations((1,3,8),2))<=set(E) and (1,3,8) not in F
rows=sorted(e for e in E if 3 not in e);cols=sorted(F)
assert len(rows)==len(cols)==17
M={(e,t):sum((-1)**i for i in range(3) if t[:i]+t[i+1:]==e) for e in rows for t in cols}
pivots='15/135/-1 16/136/-1 24/234/-1 27/237/-1 45/345/1 78/378/1 18/158/-1 26/267/1 28/248/-1 46/456/-1 57/578/1 68/368/1 48/468/-1 58/168/-1 25/258/1 56/567/1 67/256/-1'
det=1
for s in pivots.split():
    e,t,p=s.split('/');e=face(e);t=face(t);p=int(p)
    assert M[e,t]==p and abs(p)==1
    det*=p*(-1)**(rows.index(e)+cols.index(t))
    rows.remove(e);cols.remove(t)
    M={(a,b):M[a,b]-M[a,t]*p*M[e,b] for a in rows for b in cols}
assert not rows and not cols and det==-1
print('8-vertex seed: unit determinant',det,'and edge/facet incidence PASS')
for w,(u,v) in enumerate([(3,5),(2,6),(7,8),(3,8),(4,5),(3,6),(5,7),(5,6)],9):
    old=incidence(F); assert (u,v) in old
    new=set()
    for t in F:
        if u in t and v in t:
            h=next(i for i in t if i not in (u,v))
            new.add(tuple(sorted((u,w,h))));new.add(tuple(sorted((v,w,h))))
        else:new.add(t)
    F=new; E=incidence(F)
    assert len(set().union(*map(set,F)))==w
    assert min(E.values())>=2
    assert len(F)==sum(E.values())//3
assert len(F)==34 and len(E)==49 and Counter(E.values())=={2:45,3:4}
V=range(1,17)
cliques=lambda k:{t for t in combinations(V,k) if all(e in E for e in combinations(t,2))}
assert cliques(3)==F and not cliques(4)
assert set(e for e in combinations((1,2,3,5),2) if e in E)==set(map(face,'13 15 23 25'.split()))
print('16-vertex flag refinement: 49 edges, 34 triangles, 71 missing edges, induced C4 PASS')
