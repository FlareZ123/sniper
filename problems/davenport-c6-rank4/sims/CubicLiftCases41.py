#!/usr/bin/env python3
"""Check all 129 projected cases reduce to the three hard-coded signed tuples
and exceptional masks used in CubicLift41.cpp and CubicLiftSolve41.cpp."""
import json,itertools,collections,sys
A=json.load(open(sys.argv[1]));assert len(A)==129
T=set(tuple(v for v,m in a) for a in A);assert len(T)==51
C=[]
for m in range(0,4096,2):
    b=0
    for i in range(1,12):
        if m>>i&1:b^=i+4
    if not b:C.append(m)
P=[]
for p in itertools.permutations([1,2,3]):
    f=(0,)+p
    for s in range(2):
        for shift in range(4):
            q=[]
            for i in range(12):
                row=i//4;b=f[i%4]
                if row>0:b^=shift
                if s and row>0:row=3-row
                q.append(4*row+b)
            P.append(q)
D=collections.defaultdict(set)
for a in sorted(T):
    best=None; bestinfo=None
    for c in C:
        aa=tuple(((-1 if c>>i&1 else 1)*(v%5))%5+5*(((-1 if c>>i&1 else 1)*(v//5))%5) for i,v in enumerate(a))
        if any(v%5 not in (0,1) for v in aa):continue
        for p in P:
            for r in range(1,5):
                y=tuple(aa[i]%5+5*((aa[i]//5*r)%5) for i in p)
                if best is None or y<best:best=y;bestinfo=(c,p,r)
    c,p,r=bestinfo;c0=sum(((c>>i)&1)<<j for j,i in enumerate(p));assert c0 in C
    D[best].add(c0)
bases=[(1,0,0,1,5,6,6,5,21,5,20,21),(1,0,0,1,5,6,6,5,6,5,5,21),(1,0,0,1,5,6,21,5,6,5,20,21)]
expected=[[1530,2174,2280,2362,2506,2668,3178,3324],
          [150,240,436,466,530,628,644,738,816,854,934,960,1044,1138,1154,1252,1334,1360,1440,1478,1542,1632,1828,1858],
          [376,494,874,1918,2174,2362,2476,2856,3374,3704,3900]]
assert set(bases)==set(D)
for i,t in enumerate(bases):
    assert sorted(D[t])==expected[i]
    print(i,t,len(D[t]),sorted(D[t]))
print('All 129 multiplicity cases, 51 actual singleton tuples, 3 signed orbits covered.')
