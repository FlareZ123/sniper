#!/usr/bin/env python3
"""Leading constants via positive moment polynomial recurrence, exact rational arithmetic."""
from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache
from math import comb,factorial

@lru_cache(None)
def moment(k,l):
    out={}
    for h in range(1,k+l+2):
        u=0
        for j in range(max(0,h-1-k),min(h-1,l)+1):
            p=k-h+2+2*j; s=l-j
            val=p*comb(2*s+p,s)
            assert val%(2*s+p)==0
            u+=val//(2*s+p)
        if u:out[h]=F(u*factorial(k)*factorial(l),factorial(h))
    return out

def step(P):
    out=defaultdict(F)
    for (k,t),v in P.items():
        k+=1;t+=1
        for l in range(t+1):
            for h,u in moment(k,l).items():
                out[h,t-l]+=v*u*comb(t,l)/2
    return dict(out)

def leading(N):
    P={(0,0):F(2)}
    vals=[F(2)]
    for j in range(1,N+1):
        P=step(P)
        assert all(h>0 and u>0 for (h,t),u in P.items())
        vals.append(P[1,0]);print(j, P[1,0],len(P),flush=True)
    return vals

if __name__=='__main__':
    import sys,math
    vals=leading(int(sys.argv[1]) if len(sys.argv)>1 else 8)
    logs=[-math.log(math.pi)/2]
    for j,u in enumerate(vals[1:],1): logs.append(math.log(u)-(5*j-1)*math.log(2)-math.lgamma((5*j-1)/2))
    print('adjacent limiting log-concavity ratios:')
    for j in range(1,len(vals)-1):print(j,math.exp(2*logs[j]-logs[j-1]-logs[j+1]))
