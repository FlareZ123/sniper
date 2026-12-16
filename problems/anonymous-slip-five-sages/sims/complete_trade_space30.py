#!/usr/bin/env python3
"""Exact standard-library certificate: 3 trade orbits generate the full integral left kernel."""
from itertools import permutations
from collections import Counter

P = list(permutations(range(5)))
PI = {p:i for i,p in enumerate(P)}
def views(p):
    p = (-1,) + p + (-1,)
    return [p[i:i+3] for i in range(5)]
V = sorted({v for p in P for v in views(p)})
A = [[int(v in views(p)) for p in P] for v in V]
assert len(V)==100 and all(sum(r)==6 for r in A)
SEEDS = [
    ('02341 10243 12034 20431', '02431 10234 12043 20341'),
    ('03142 04231 13240 14032 23041 24130', '03241 04132 13042 14230 23140 24031'),
    ('01324 01423 02341 02431 03241 10342 10432 12304 12403 13042 20314 20413 21340 21430 23140',
     '01342 01432 02314 02413 03142 10324 10423 12340 12430 13240 20341 20431 21304 21403 23041'),
]
def orbit(plus,minus):
    pos=[tuple(map(int,s)) for s in plus.split()]
    neg=[tuple(map(int,s)) for s in minus.split()]
    assert len(set(pos+neg))==len(pos)+len(neg)
    assert Counter(v for p in pos for v in views(p))==Counter(v for p in neg for v in views(p))
    out=set()
    for a in P:
        for rev in (False,True):
            r=[0]*120
            for s,side in ((1,pos),(-1,neg)):
                for p in side:
                    r[PI[tuple(a[i] for i in (p[::-1] if rev else p))]]=s
            out.add(min(tuple(r),tuple(-x for x in r)))
    return sorted(out)

def eliminate(rows):
    """Integer row operations: swap, negate, add an integer multiple.
    No division or modular inference. A unit pivot makes its column zero
    in all remaining rows. The returned pivot minor is unimodular."""
    R=[list(r) for r in rows];piv=[];basis=[]
    while any(map(any,R)):
        nc=[sum(x!=0 for x in col) for col in zip(*R)]
        nr=[sum(x!=0 for x in r) for r in R]
        opts=[(nr[i]*nc[j],nr[i],nc[j],i,j) for i,r in enumerate(R) for j,x in enumerate(r) if abs(x)==1]
        assert opts, ('nonunit residual',len(piv))
        _,_,_,i,j=min(opts);r=R.pop(i);r=[x*r[j] for x in r]
        assert r[j]==1 and all(r[k]==0 for k in piv)
        piv.append(j);basis.append(r)
        R=[[x-s[j]*y for x,y in zip(s,r)] if s[j] else s for s in R]
        assert all(s[j]==0 for s in R)
    return piv,basis

def certify():
    orbits=[orbit(*s) for s in SEEDS]
    assert [len(r) for r in orbits]==[30,10,40]
    R=sorted(set().union(*map(set,orbits)))
    assert len(R)==80
    assert all(sum(x*y for x,y in zip(a,r))==0 for a in A for r in R)
    pA,_=eliminate(A);pR,_=eliminate(R)
    assert (len(pA),len(pR))==(75,45)
    assert len(set(pR))==45
    # The first two orbits have rational rank 39 but their integer lattice
    # is not saturated, so do not insist on unit pivots for that submatrix.
    print('orbit sizes',list(map(len,orbits)),'incidence rank',len(pA),'trade rank',len(pR))
    print('trade unit pivots',pR)
    return A,R
if __name__=='__main__':certify()
