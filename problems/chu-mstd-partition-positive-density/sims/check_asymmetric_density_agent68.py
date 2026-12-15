#!/usr/bin/env python3
"""Independent exact seed checks and finite regression of A68's bridge proof."""
from fractions import Fraction
C={0,2,5}
P={0,1,2,5}
Q=set(range(8))-P
def sums(a,b): return {x+y for x in a for y in b}
def missing(a,b,stop): return set(range(stop))-sums(a,b)
def old(x,left,color):
    v=x in ({0,1,6} if left else {0,1,5,7}) if x<8 else x%8 in P
    return v==color
for color,want in [(True,({3,4,5},{3,4},{3,4,12})),(False,({0,1,2,3},{0,1,2,3,11},{0,1,2,3,12}))]:
    l,r=[{x for x in range(32) if old(x,left,color)} for left in (True,False)]
    assert (missing(l,l,32),missing(r,r,32),missing(l,r,32))==want
    assert 2*len(want[2])-len(want[0])-len(want[1])==1
for B in (P,Q): assert {(a+b)%8 for a in B for b in B}==set(range(8))
a,b={0,1,2,4},{0,1,3}
assert (missing(a,a,7),missing(b,b,7),missing(a,b,7))==(set(),{5},{6})
# A66 independently reviewed seed.
l0=int("9d8c14d5c9d961184676f1126987d62c",16)
r0=int("1481f491594406255ca689dbbe439728",16)
l,r=[{i for i in range(128) if z>>i&1} for z in (l0,r0)]
lc,rc=set(range(128))-l,set(range(128))-r
assert (missing(l,l,128),missing(r,r,128),missing(l,r,128))==({0,1,2,3,9},{0,1,2,3,4,5,7,9},{0,1,2,3,4,9,16})
assert (missing(lc,lc,128),missing(rc,rc,128),missing(lc,rc,128))==({3},set(),{16})
assert [len(z&set(range(65))) for z in (l,r,lc,rc)]==[31,34,34,31]
for z in (l,r,lc,rc): assert set(range(128,193))<=sums(z,z)
assert 4*(384*Fraction(1,2)**31+8*Fraction(3,4)**64)<Fraction(1,100)
for h in range(16): assert any((h-j)%16 not in C for j in C)
checks=0
for M in range(48,121,8):
    S=16*M
    def blocked(x): return x//M%16 in C
    # All reflection phases, each residue, both borrow cases (one period).
    for s in range(7*M,7*M+S):
        for r in range(8):
            n=sum(any(not blocked(s-(j*M+u)) for j in C) for u in range(r,M,8))
            assert n==M//8
            checks+=1
    for side in (True,False):
        for color,residues in ((True,P),(False,Q)):
            seed={x for x in range(M) if old(x,side,color)}
            assert set(range(32,2*M-15))<=sums(seed,seed)
            for s in range(2*M-15,7*M):
                r=next(r for r in residues if (s-r)%8 in residues)
                partners=[s-x for x in range(8,M-16) if x%8==r]
                assert len(partners)==(M-24)//8
                assert len(partners)*16>=M
                assert all(M<=y<S and (not blocked(y) or y%8 in residues) for y in partners)
                checks+=1
        new=(a if side else b)|set(range(7,M))
        assert set(range(7,2*M-1))<=sums(new,new)
        for s in range(2*M-1,7*M):
            assert all(M<=s-x<S for x in range(7,M))
            checks+=1
    # Exact late disjoint-pair check across a full cycle of offsets.
    for s in range(64*M,80*M):
        L=s-2*M+1
        pairs=sum(not blocked(x) and not blocked(s-x) for x in range(M,(s+1)//2))
        assert pairs>=L//4
        checks+=1
print(f"PASS: both earlier seeds, A66 rational error, asymmetric schedule, {checks} exact finite bridge checks")
