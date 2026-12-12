#!/usr/bin/env python3
"""Exact scalar necessary condition and small-palette local profiles."""
from fractions import Fraction as F
from itertools import product

def necessary(q,s):
    n=q-1
    if q<s+2 or s<1:
        return True
    t=F(s,n); b=F(2*s+1,2*n); a=1-b
    if a<=0 or t>F(1,2):
        return True
    d=(b/a)**2
    if d>F(1,3):
        return True
    c=d/(1-d)
    lower=4*a*(1-d)+(2-4*t)*a*(4*d-2*c)
    return 8*t*F(q,n)>=lower

def upper(s):
    # The previously established bound H_s(C4)<=4s holds for s>=2.
    return max(q for q in range(1,4*s+1) if necessary(q,s))

def profiles(mask,K):
    r=[(mask>>i)&1 for i in range(4)]
    pairs=[]
    for i in range(4):
        p,t=r[i],r[(i+1)%4]
        vv=[]
        for a,b in product(range(p,7+p),range(t,7+t)):
            x,y=7-a,7-b
            imax=min(x-1+p,y-1+t)
            if x*y-imax<=2*(x+y) and a+b<=K-12:
                vv.append((a,b))
        pairs.append(vv)
    for e in product(*pairs):
        if sum(sum(x) for x in e)!=K: continue
        if any(not r[(v+2)%4] and e[(v-2)%4][1]+e[(v+1)%4][0]-r[(v-1)%4]*r[(v+1)%4]<5 for v in range(4)): continue
        yield e

if __name__=='__main__':
    for s in [2,3,4,10,20,50,100,1000,10000]:
        print(s,upper(s))
    for m in [1,3,5,7,15]:
        print('mask',m,[(k,sum(1 for _ in profiles(m,k))) for k in range(16,19)])
