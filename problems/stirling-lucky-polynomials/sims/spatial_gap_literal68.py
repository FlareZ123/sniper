#!/usr/bin/env python3
"""Literal reverse-history count for the single synchronized-gap witness."""
from collections import Counter
from functools import lru_cache
js=(0,1,2,4,7,8,9);n=10
c0=tuple(2 if i in js else 0 for i in range(n));key=(0,0,0,0,0,1,1,1,1,1,3,4,5,12);L=(12,5,4,3)
@lru_cache(None)
def moves(c):
    h=0;q=[]
    for x in c:h=max(0,h+x-1);q.append(h)
    q+=list(range(h-1,-1,-1));pending=max((i for i,x in enumerate(c) if x==1),default=-1)
    out=[]
    for j,x in enumerate(c):
        if x==0 or j<pending:continue
        b=next(i for i in range(j,len(q)) if q[i]==0)
        y=list(c);y[j]-=1;out.append((j,b-j,tuple(y)))
    return out
F=Counter();rem=Counter(key)
def rec(c,w,k):
    if not any(c):F[w]+=1;return
    for j,d,x in moves(c):
        if rem[d]==0:continue
        if d>=2 and (k==len(L) or L[k]!=d):continue
        rem[d]-=1;rec(x,w+(d,),k+(d>=2));rem[d]+=1
rec(c0,(),0)
assert sum(F.values())==3115 and len(F)==341 and max(F.values())==120
assert F[(12,5,4,3)+(1,0)*5]==120
print('witness literal histories',sum(F.values()),'numerical words',len(F),'actual max',max(F.values()),'max words',F.most_common(3))
