#!/usr/bin/env python3
"""Check explicit order-three relative-scalar invariant 45-line spread in PG(3,7)."""
from itertools import product, combinations
q=7
P1=[(1,t) for t in range(q)]+[(0,1)]
Q=(1,2,4)
MATRICES=(
 (1,0,0,2), (3,0,0,5), (0,3,1,0), (3,5,5,2),
 (0,1,6,0), (1,2,1,6), (1,1,2,6), (3,3,3,1),
 (3,6,6,4), (1,5,3,5), (1,4,4,6), (1,6,5,3), (1,3,6,6),
)
def canon(v):
    z=pow(next(t for t in v if t),-1,q)
    return tuple(x*z%q for x in v)
def line(v,w):
    return frozenset(canon(tuple((a*x+b*y)%q for x,y in zip(v,w))) for a,b in P1)
S=[]
for a,b,c,d in MATRICES:
    assert (a*d-b*c)%q
    for k in Q:
        S.append(line((1,0,k*a%q,k*c%q),(0,1,k*b%q,k*d%q)))
for t in range(1,7):
    S.append(line((1,t,0,0),(0,0,1,t)))
assert len(S)==45 and all(len(L)==8 for L in S)
covered=set().union(*S)
assert len(covered)==360
assert {frozenset(canon((a,b,2*c%q,2*d%q)) for a,b,c,d in L) for L in S}==set(S)
points={canon(v) for v in product(range(q),repeat=4) if any(v)}
holes=points-covered
assert len(points)==400 and len(holes)==40
candidates={line(v,w) for v,w in combinations(holes,2)}
assert all(not L<=holes for L in candidates)
print('PASS: lines',len(S),'holes',len(holes),'relative C3 invariant; distinct hole-pair lines',len(candidates),'addable 0')
