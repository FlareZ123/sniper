#!/usr/bin/env python3
"""Exact diagnostics for partial digit-lift boundary and planar defect certificates."""
from itertools import product
from math import gcd


def add(p, q):
    return tuple(a+b for a,b in zip(p,q))


def shift(S, v, k=1):
    return {add(p,tuple(k*t for t in v)) for p in S}


def tiles(S, v):
    S=set(S)
    while S:
        p=min(S, key=lambda p: sum(a*b for a,b in zip(p,v)))
        q=add(p,v)
        if q not in S:
            return False
        S.remove(p)
        S.remove(q)
    return True


def check_planar(d, masks):
    c=3; h=c*d
    assert len(masks)==h and all(0<=m<1<<d for m in masks)
    S={(y,z) for y,m in enumerate(masks) for z in range(d) if m>>z&1}
    for v,m in [((1,0),h),((0,1),d),((c,1),d)]:
        T=shift(S,v,m)
        assert not S&T and tiles(S|T,v) and not tiles(S,v)
    Y=[z for z in range(d) if all((y,z) in S for y in range(h))]
    Z=[y for y in range(h) if all((y,z) in S for z in range(d))]
    Q=[t for t in range(c) if all((t+c*z,z) in S for z in range(d))]
    assert len(Y)==len(Z)==len(Q)==1 and Q==[0] and Z[0]%c==0
    return len(S),Y,Z,Q


def main():
    for b,c in [(1,1),(1,2),(2,3),(3,4),(4,5)]:
        A={i+s for i in (0,1) for s in (0,b,c,b+c)}
        D={q-p for p,q in product(A,repeat=2) if q>p}
        allowed=[h for h in range(2,max(D)+2) if len({a%h for a in A})==len(A)]
        assert allowed==([max(D)+1] if b!=4 else [7,11])
        assert all(h>c for h in allowed)
        for h in allowed:
            assert h//gcd(b,h)>=3 and h//gcd(c,h)>=3
        print((b,c), 'corner', sorted(A), 'small allowed periods',allowed)
    assert check_planar(7,[15,15,15,63,63,63,126,111,111,127,123,123,63,126,126,126,126,126,120,12,12])==(111,[3],[9],[0])
    assert check_planar(9,[63,63,108,255,255,252,438,486,204,492,495,447,511,207,495,495,414,414,198,510,510,510,447,399,492,102,6])==(173,[2],[12],[0])
    print('PASS: five corner tables and two exact nontrivial planar defect certificates')


if __name__=='__main__':main()
