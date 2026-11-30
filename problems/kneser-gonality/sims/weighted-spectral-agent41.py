#!/usr/bin/env python3
"""Exact finite spectral checks; degree majority extends to all larger n."""
from math import comb
from fractions import Fraction
import sys
def C(n,k):
    return comb(n,k) if 0<=k<=n else 0
def spectrum(n,k,t):
    return [sum((-1)**(j-u)*C(j,u)*sum(C(k-u,s-u)*C(n-k-j+u,k-j-s+u)
            for s in range(u,t)) for u in range(j+1)) for j in range(k+1)]
def check(m,t):
    k=m+t-1
    n=max(2*k+1,(t+1)*m)
    start=n
    beta=C(2*m,m)//2
    minimum=None
    while True:
        N=C(n,k)
        alpha=C(n-t,m-1)
        lam=spectrum(n,k,t)
        d=lam[0]
        g=d-max(lam[1:])
        assert d==sum(C(k,s)*C(n-k,k-s) for s in range(t))
        if 2*d>N:
            print("PASS",m,t,"k",k,"checked",start,"through",n-1,
                  "first majority",n,"min connected-cut ratio",minimum)
            return True
        q=min(alpha//beta+1,N//2)
        assert q>=2
        ratio=Fraction(g*q*(N-q),N*(N-alpha))
        minimum=ratio if minimum is None else min(minimum,ratio)
        if ratio<1 and not (2*d-2>=N-alpha and 3*g*(N-3)>=N*(N-alpha)):
            print("FAIL",m,t,"k",k,"n",n,"q",q,"ratio",ratio)
            return False
        n+=1
if __name__=="__main__":
    if len(sys.argv)!=3:
        raise SystemExit("usage: weighted-spectral-agent41.py m t")
    raise SystemExit(0 if check(int(sys.argv[1]),int(sys.argv[2])) else 1)
