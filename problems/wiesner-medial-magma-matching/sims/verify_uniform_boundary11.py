#!/usr/bin/env python3
"""Exact replay of uniform mixed-row boundary exclusions (Agent11)."""
from verify_and11 import gridbal,Q,parts,bal
from math import comb

expected={(19,7,1):list(range(13)),(23,7,3):[0,1,2,16],
          (23,8,3):[0,1,14,15],(23,9,2):[0,1,11,12,13,14]}
seen={}
for n in (19,21,23):
    R=(n-1)//2
    for m in range(7,R):
        a=n-m;delta=R-m
        for b in range(1,m):
            p=m-b
            if a!=p*delta:continue
            gaps=[]
            for k in range(a+1):
                z=min(Q(v) for v in parts(a-k,p)
                      if sum(min(x,delta) for x in v)<=delta+b)
                q=p*comb(delta,2)+(p-1)*comb(a,2)+b*(z+bal(k,b))
                cap=R*comb(a,2)-(gridbal(a,a*a-k*k,p)+gridbal(a,k*k,b)+1)//2
                gaps.append(q-cap)
            seen[n,m,b]=[k for k,g in enumerate(gaps) if g>0]
            print((n,m,b),'gaps',gaps)
assert seen==expected
print('PASS: all equality-boundary cases; uniform B0 row excluded for',seen)
