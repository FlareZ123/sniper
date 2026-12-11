#!/usr/bin/env python3
"""Exact scalar profiles for A108's connectivity-four cubic signed factor.
No external dependencies. Tests all orders via F <= 2, not a graph census.
Types 0,1,2,3 = (cap,same B), (cap,different B),
              (genuine,same B), (genuine,different B).
Locations 0=absent, 1=X, 2=Y; center followed by three neighbors.
"""
from itertools import product, combinations, combinations_with_replacement

LOCS = list(product(range(3), repeat=4))
STAR = [(0,i) for i in range(1,4)]
NEIGHBOR = list(combinations(range(1,4),2))

def spins(types,a):
    return (1 if a==0 else -3,) + tuple(3 if a^(t//2)^(t%2) else -1 for t in types)

def bound(types,sp,loc,F,mask=None):
    g=(0,)+tuple(t//2 for t in types)
    chi=tuple(g[i]^(loc[i]==2) for i in range(4))
    I=[i for i in range(4) if loc[i]]
    z=len(I)+F
    C=sum(sp[i]*(3-2*loc[i]) for i in I)+3*F
    if C>-4:
        return C
    assert z>0
    n0=sum(chi[i]==0 for i in I if i!=0)
    n1=sum(chi[i]==1 for i in I if i!=0)
    edges=STAR if mask is None else STAR+[e for j,e in enumerate(NEIGHBOR) if mask>>j&1]
    eg=sum(i in I and j in I and chi[i]==chi[j] for i,j in edges)
    eb=sum(i in I and j in I and chi[i]!=chi[j] for i,j in edges)
    eb+=max((n0+k)*(n1+F-k) for k in range(F+1))
    if mask is not None:
        eb-=n0*n1
    # d has parity z; on a fixed parity d-2*floor(d/4) is nondecreasing.
    d=max(4,3*z-2*eb-2*eg)
    d+=(z-d)%2
    lower=C+2*eg+d-2*(d//4)
    if len(I)==4 and z%2==0:
        lower=min(lower,C+2*max(eg,(3*z+1)//2-eb))
    return lower

def bad(types,sp,mask=None):
    # all strategies used have sum absolute spins <= 12, so F<=2 whenever C<=-4.
    assert sum(map(abs,sp))<=12
    return [(loc,F,bound(types,sp,loc,F,mask)) for loc,F in product(LOCS,range(3))
            if bound(types,sp,loc,F,mask)<=-4]

# Four remaining local type multisets when both ordinary phases fail.
A=(3,2,2); B=(0,2,2); C=(0,1,2); D=(0,1,1)
expected_sorted={tuple(sorted(t)) for t in (A,B,C,D)}
assert {t for t in combinations_with_replacement(range(4),3)
        if bad(t,spins(t,0)) and bad(t,spins(t,1))}==expected_sorted
# All these failures are adverse and contain no free root; table records all locations.
expected={
 A: ({(0,1,2,2),(2,1,2,2),(2,0,2,2)}, {(1,2,1,1)}),
 B: ({(2,1,2,2),(2,0,2,2)}, {(1,2,1,1),(1,2,1,0),(1,2,0,1),(1,2,0,0)}),
 C: ({(0,1,2,2),(0,0,2,2),(2,1,2,2)}, {(1,2,1,1),(1,2,0,1),(1,2,0,0)}),
 D: ({(0,1,2,2)}, {(1,2,0,0)}),
}
for t,(e0,e1) in expected.items():
    for a,e in enumerate((e0,e1)):
        assert set(bad(t,spins(t,a)))=={(l,0,-4) for l in e}, (t,a,bad(t,spins(t,a)))
# Shift center's exact spin from -3 to 5; same residue and parity.
alt=(5,3,-1,-1)
for mask in range(8):
    assert bad(B,alt,mask)==[((2,2,0,0),0,-4)], (mask,bad(B,alt,mask))
assert set(bad(C,alt,5))=={(l,0,-4) for l in ((2,0,1,0),(2,2,0,0),(2,2,1,0),(2,2,1,1))}
print('PASS: 20 ordinary type multisets, all ordinary exceptional locations, 9 shifted-spin star masks.')
