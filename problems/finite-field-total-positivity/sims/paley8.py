#!/usr/bin/env python3
"""Exact Paley square-order small-field stability checks.
Uses the independent Field construction in psd8.py. Every clique of size >=2
can be normalized to contain 0,1 by a translation and square scaling.
If it is not on their subfield line it contains a third vertex outside F_q.
Enumerate every such choice, then recurse on the remaining common neighbors.
"""
from psd8 import Field


def check(p,e,limit):
    q=p**e; F=Field(p,2*e); n=F.q
    def power(x,k):
        y=1
        while k:
            if k&1: y=F.mul[y][x]
            x=F.mul[x][x]; k//=2
        return y
    sub={x for x in range(n) if power(x,q)==x}
    assert len(sub)==q
    N=[]
    for x in range(n):
        mask=0
        for y in range(n):
            if F.chi[F.sub[x][y]]==1: mask |= 1<<y
        N.append(mask)
    common=N[0]&N[1]
    thirds=[z for z in range(n) if z not in sub and common>>z&1]
    calls=0
    def search(mask,need):
        nonlocal calls
        calls+=1
        if need==0: return ()
        while mask.bit_count()>=need:
            b=mask&-mask; mask ^= b; z=b.bit_length()-1
            r=search(mask&N[z],need-1)
            if r is not None: return (z,)+r
        return None
    for z in thirds:
        t=search(common&N[z],limit-3)
        if t is not None:
            C=(0,1,z)+t
            assert all(F.chi[F.sub[x][y]]==1 for i,x in enumerate(C) for y in C[:i])
            print('COUNTEREXAMPLE',q,'size',limit,'clique',C,'poly',F.f,flush=True)
            return C
    print('PASS q',q,'no noncollinear clique of size',limit,'thirds',len(thirds),'calls',calls,'poly',F.f,flush=True)
    return None

if __name__=='__main__':
    for p,e in [(3,2),(11,1),(13,1),(17,1)]:
        q=p**e
        assert check(p,e,q-3) is None
    assert check(5,1,3) is not None
    assert check(7,1,5) is not None
