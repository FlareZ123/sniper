#!/usr/bin/env python3
"""Exhaustive diagnostic of the last-internal bound, not a proof premise."""
from shifted_layout17 import *
from math import factorial, comb
from collections import Counter
import sys
N=int(sys.argv[1]) if len(sys.argv)>1 else 8
checks=Counter(); maxlayout=Counter()
for n in range(1,N+1):
    nstates=0; fibers=0
    for c in product(range(3),repeat=n):
        E=max(0,profile(c)[n-1]-1)
        z=Counter(tuple(d for j,d in h) for h in quotient(c))
        for w,Nw in z.items():
            L=len(w); m=L-E
            assert m>=0
            upper=1 if m==0 else min(factorial(L)//factorial(E),2*factorial(m)*comb(L-1,m-1))
            assert Nw<=upper,(c,w,m,Nw,upper)
            if m==1:assert Nw<=2
            checks[m]+=1;maxlayout[m]=max(maxlayout[m],Nw)
        nstates+=1;fibers+=len(z)
    print(n,nstates,fibers, 'm1 cases',checks[1], 'max m1',maxlayout[1],flush=True)
print('all',sum(checks.values()),'max layout by m',sorted(maxlayout.items()))
