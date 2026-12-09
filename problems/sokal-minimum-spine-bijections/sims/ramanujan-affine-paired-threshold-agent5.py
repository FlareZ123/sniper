"""Exact sufficient cutoffs from signed-pair cardinal polynomials (Agent 5).
Python 3; no dependencies. The analytic proof does not depend on these scans.
"""
from fractions import Fraction as F
from functools import lru_cache

def mul(p,q,limit=None):
    n=len(p)+len(q)-1
    if limit is not None: n=min(n,limit+1)
    r=[F(0)]*n
    for i,a in enumerate(p):
        for j,b in enumerate(q):
            if i+j<n:r[i+j]+=a*b
    return tuple(r)

@lru_cache(None)
def hpoly(t,k):
    if t==0:return (F(1),)
    return mul(hpoly(t-1,k),(F(1),F(1,t)),k)

@lru_cache(None)
def pairpoly(m,n):
    p=(F(1),)
    for i in range(1,n+1):
        p=mul(p,(F(1),F(1,i),F(1,i*i)) if i<=m else (F(1),F(1,i)))
    return p

@lru_cache(None)
def threshold(m,n):
    m,n=sorted((m,n));k=m+n;p=pairpoly(m,n)
    t=k
    while True:
        h=hpoly(t,k)
        if all(a>=b for a,b in zip(h,p)):return t
        t+=1

@lru_cache(None)
def harmonic(t):
    return sum((F(1,i) for i in range(1,t+1)),F(0))

def old(k):
    s=harmonic(k//2)+harmonic((k+1)//2)
    t=k
    while harmonic(t)<s:t+=1
    return t

if __name__=='__main__':
    expected=[1,3,5,7,8,10,12,14,16,18,20,22,25,27,29,32,34,37,39,42,44,47,49,52,55,57,60,63,66]
    for r in range(2,31):
        k=r-1
        tt=max(threshold(j,k-j) for j in range(k//2+1))
        prior=old(k)
        assert tt==expected[r-2] and tt<=prior and tt<=40*r-1
        print(r,tt,prior,flush=True)
