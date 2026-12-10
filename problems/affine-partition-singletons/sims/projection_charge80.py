#!/usr/bin/env python3
"""Exact rational companion to ProjectionCharge80.lean; no dependencies."""
from fractions import Fraction as Q
from math import comb

CASES = [(153,3,Q(1,17)), (170,4,Q(1,13)), (187,5,Q(1,12)),
         (204,6,Q(1,11)), (221,7,Q(1,12)), (238,9,Q(1,9)),
         (255,12,Q(3,19))]


def local(n,k,c,b):
    cap = {r:(n-r)//(17-r) for r in range(2,17)}
    assert min(cap.values())>0
    charge = {r:b*max(0,comb(r,2)-k)/cap[r] for r in cap}
    a = {r:c*comb(r,3)-charge[r] for r in cap}
    margins = [512*c+2*charge[9]-8*k]
    for t in range(17,17+k):
        for r in range(2,17):
            s=t-r
            lower=max(comb(t,3)-(r-2)*comb(t,2)//3,
                      comb(t,3)-comb(r,3)-min(comb(s,3),(r-2)*comb(s,2)//3)-comb(s,2))
            dirs=min(18,18 if t>=26 else t-9,t-r+int(r<=t-16))
            if t==17:
                dirs=min(dirs,7)
            w=(k+17-t)*dirs
            eta=max(a[u]/comb(u,2) for u in range(2,r+1))
            lb=max(c*lower+charge[r],c*comb(t,3)-a[r]-eta*(comb(t,2)-comb(r,2)))
            margins.append(lb-w)
    assert min(margins)>=0, (n,k,min(margins))
    return min(margins)


for n,k,c in CASES:
    m=n//17
    b=m+Q(max(0,k-9),9)
    for d in range(k+1):
        assert (k-d)*(m-2*d//17)>=m*k-b*d
    assert b>=m
    gap=m*k*5220-b*comb(n,2)-c*comb(n,3)
    assert gap>0
    print(n,'J<=',2*(k-1),'c=',c,'b=',b,'gap=',gap,'min_local=',local(n,k,c,b))

n=289
c=Q(3,256)
gap=88741-comb(n,2)-c*comb(n,3)
assert gap>0
print('injective n<=289, d>=5','gap=',gap,'min_local=',local(n,1,c,Q(1)))
