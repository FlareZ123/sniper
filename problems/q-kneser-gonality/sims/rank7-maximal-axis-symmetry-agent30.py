#!/usr/bin/env python3
"""Exact rank-seven maximal-axis symmetry witness; standard library only."""
from collections import Counter

def mul(a,b):
    z=0
    while b:
        if b&1: z^=a
        b>>=1; a<<=1
        if a&16: a^=19
    return z

def lin(cols,x):
    z=0
    for i,c in enumerate(cols):
        if (x>>i)&1: z^=c
    return z

def graph(row):
    F,C,G,E=row[:4],row[4:7],row[7:11],row[11:14]
    return {(x,b,lin(F,b)^lin(C,x),lin(G,b)^lin(E,x))
            for x in range(8) for b in range(16)}-{(0,0,0,0)}

def transform(p,g):
    s,t,j,w=g
    x,b,c,d=p
    if w: b,c=c,b
    for _ in range(j):
        x,b,c,d=mul(x,x),mul(b,b),mul(c,c),mul(d<<1,d<<1)>>1
    return (x,b^mul(t,x),c^mul(s,x),
            d^((mul(s,b)^mul(t,c)^mul(mul(s,t),x))>>1))

def main():
    zero=(0,0,0,0)
    V={(x,b,c,d) for x in range(8) for b in range(16)
       for c in range(16) for d in range(8)}-{zero}
    boundary=[]
    for s in range(16):
        boundary.append({(x,b,mul(s,x),mul(s,b)>>1)
                         for x in range(8) for b in range(16)}-{zero})
        boundary.append({(x,mul(s,x),c,mul(s,c)>>1)
                         for x in range(8) for c in range(16)}-{zero})
    bc=Counter(p for H in boundary for p in H)
    assert len(bc)==2032 and set(bc.values())=={2}
    B0={(0,b,b,d) for b in range(16) for d in range(8)}-{zero}
    B1=graph((6,12,11,5,2,5,14,2,7,1,6,3,2,6))
    B2=graph((6,11,12,2,3,1,3,0,3,6,4,5,4,7))
    axes=[B0,B1,B2]
    assert all(len(H)==127 for H in axes)
    assert not (B0&B1 or B0&B2 or B1&B2)
    assert not set(bc)&set.union(*axes)
    G=[(0,0,0,0),(7,6,0,0),(8,10,2,0),(15,12,2,0),
       (0,10,1,1),(7,12,1,1),(8,6,3,1),(15,0,3,1)]
    # Check group closure as linear maps on a binary basis.
    basis=[tuple((1<<j) if i==k else 0 for i in range(4))
           for k,n in enumerate((3,4,4,3)) for j in range(n)]
    signatures={tuple(transform(p,g) for p in basis) for g in G}
    assert len(signatures)==8
    for g in G:
        assert {transform(p,g) for p in B0}==B0
        assert {frozenset(transform(p,g) for p in H) for H in (B1,B2)}=={frozenset(B1),frozenset(B2)}
        assert {transform(p,g) for p in bc}==set(bc)
        for h in G:
            assert tuple(transform(transform(p,h),g) for p in basis) in signatures
    R=V-set(bc)-B0-B1-B2
    remaining=set(R); counts=Counter()
    while remaining:
        p=min(remaining)
        orbit={transform(p,g) for g in G}
        assert orbit<=remaining
        remaining-=orbit
        counts[len(orbit)]+=1
    assert len(R)==13970 and counts=={8:1722,4:47,2:3}
    print("PASS: disjoint compatible axes; group order 8; 1772 residual point orbits")
if __name__=="__main__": main()
