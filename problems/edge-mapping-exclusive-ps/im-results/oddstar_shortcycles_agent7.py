#!/usr/bin/env python3
"""Necessary residual-only paired-cycle relaxation, q=8 alpha<=2.
All cycle leaves good for hub. -1 denotes a private outside endpoint, not equality.
Only forced saturation obstructions and exact independent-triple covering are used.
"""
from itertools import product,combinations
from collections import Counter

def cases(n):
    V=range(n);opts=[[-1]+[j for j in V if (j-i)%n not in {0,1,2,n-1,n-2}] for i in V]
    for z in product(*opts):
        if any(j>=0 and z[j]==i for i,j in enumerate(z)):continue
        E={tuple(sorted((i,(i+2)%n))) for i in V}
        E.update(tuple(sorted((i,j))) for i,j in enumerate(z) if j>=0)
        if any(not any(e in E for e in combinations(S,2)) for S in combinations(V,3)):continue
        H=[{(i-1)%n,(i+1)%n,(i+2)%n}|({z[i]} if z[i]>=0 else set()) for i in V]
        U=set()
        for i in V:
            j=(i+2)%n
            hits={(i-1)%n}|({z[i]} if z[i]>=0 else set())
            if hits&H[j]:U.add(j)
            if z[i]>=0:
                j=z[i]
                if {(i-1)%n,(i+1)%n}&H[j]:U.add(j)
        yield z,tuple(sorted(U))

if __name__=='__main__':
    expected=[(5,1,5),(6,27,0),(7,289,4),(8,1074,4)]
    for n,count,minimum in expected:
        rows=list(cases(n));c=Counter(len(u) for z,u in rows);m=min(c) if c else None
        print(n,'eligible',len(rows),'histogram',sorted(c.items()),'minimum',m)
        assert len(rows)==count and m==minimum
        if n==6:
            assert all(len(u)>=3 for z,u in rows if any(j>=0 for j in z))
