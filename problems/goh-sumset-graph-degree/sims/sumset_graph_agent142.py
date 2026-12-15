#!/usr/bin/env python3
"""Exact finite checks of the sharp integer tradeoff; no external dependencies."""
from itertools import product, combinations

def data(B,C):
    A=B|C
    S={a+b for a in A for b in B}
    ds={x:sum(x!=y and x+y not in S for y in C) for x in C}
    return len(S), min(ds.values())

def sharp(b,d):
    return min(3*b+d-1,2*b+2*d-1)

def complete(b,c):
    if b>=c-1:
        return set(range(b)),set(range(b+c-2,b+2*c-2))
    H=2*(b+c)
    return set(range(H,H+b)),set(range(c))

def check():
    count=0
    for v in product(range(3),repeat=11):
        B={i for i,x in enumerate(v) if x==1}
        C={i for i,x in enumerate(v) if x==2}
        if not B or not C: continue
        b,c=len(B),len(C)
        M,d=data(B,C)
        assert M>=2*b+c-1,(B,C,M,d)
        if d:
            assert M>=min(3*b+c-2,2*b+2*d-1),(B,C,M,d)
            assert M>=sharp(b,d)
        assert d<=max(0,M-3*b+1,(M-2*b+1)//2)
        if b+c<=8: assert b*d<=M,(B,C,M,d)
        count+=1
    for b in range(1,31):
        for c in range(2,31):
            B,C=complete(b,c)
            assert len(B)==b and len(C)==c and not B&C
            M,d=data(B,C)
            assert d==c-1
            assert M==min(3*b+c-2,2*b+2*c-3)
            assert M==sharp(b,d)
    for b in range(1,21):
        for budget in range(2*b,4*b+40):
            d=max(0,budget-3*b+1,(budget-2*b+1)//2)
            B,C=complete(b,d+1) if d else (set(range(b)),{b})
            M,got=data(B,C)
            assert M<=budget and got==d and sharp(b,d+1)>budget
    assert data({13,14},set(range(7)))==(11,6)
    pairs=[(b,c) for b in range(1,8) for c in range(1,9-b) if (c-3)*b>c-1]
    assert pairs==[(2,6),(3,5),(4,4)],pairs
    print(f"PASS: {count} disjoint nonempty bounded colorings; 870 sharp complete constructions; exact budget inversions; cardinality-nine witness.")
if __name__=="__main__": check()
