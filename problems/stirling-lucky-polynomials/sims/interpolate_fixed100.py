#!/usr/bin/env python3
"""Exact finite interpolation for any fixed lucky deficit; independent integer DP."""
from collections import defaultdict
from fractions import Fraction
from math import comb
import sympy as s

def row(j,N):
    states={(j,()):1}; b=[]
    for m in range(N+1):
        b.append(sum(v for (r,hs),v in states.items() if not r))
        if m==N:break
        nxt=defaultdict(int)
        for (r,hs),v in states.items():
            h=hs[0] if hs else 2*m+1
            for g in range(h):
                nxt[r,((g+2,)+tuple(p+2 for p in hs))[:r+1]]+=v
            if r:
                for g in range(h,2*m+1):
                    nh=tuple(sorted([g+1,g+2]+[p+2 if p>g else p for p in hs[1:]]))[:r]
                    nxt[r-1,nh]+=v
        states=nxt
    return b,len(states)

def reconstruct(j,b):
    N=7*j-1; p=5*j-1
    assert j>=1 and len(b)>=N+1
    a=[Fraction(0)]*(N+1)
    for n in range(N+1):
        w=Fraction((-1)**n*b[n],4**n)
        for k in range(min(n+1,N-n)+1):
            v=w*comb(n+1,k)*2**(n+1-k)
            for l in range(min(p,N-n-k)+1):a[n+k+l]+=v*comb(p,l)
    D=s.Symbol('D')
    return s.cancel(sum(s.Rational(v.numerator,v.denominator)*(D-1)**k for k,v in enumerate(a))/(D**p*(D+1)))

if __name__=='__main__':
    import sys
    from time import monotonic
    from edge4_certificate100 import L,DIV
    for j in range(1,int(sys.argv[1] if len(sys.argv)>1 else 3)+1):
        t=monotonic();b,states=row(j,7*j-1);f=reconstruct(j,b);D=s.Symbol('D')
        if j in DIV:
            expected=sum(s.Rational(v,DIV[j])*D**k for k,v in L[j].items())
            assert s.cancel(f-expected)==0
        print(j,'states',states,'seconds',round(monotonic()-t,3),'F',s.expand(f),flush=True)
