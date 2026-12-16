#!/usr/bin/env python3
"""Independent product enumeration and sharp-margin certificate.
For each cap m, multiply factors for the forest Euler product and
for the nonempty forest-slot multiset product in increasing weight.
Only integer arithmetic and the ordinary multiset binomial theorem.
"""
from fractions import Fraction
from math import comb
import argparse


def multiset_coeffs(a,k):
    out=[1]
    for j in range(1,k+1):
        num=out[-1]*(a+j-1)
        q,r=divmod(num,j)
        assert r==0
        out.append(q)
    return out


def counts(N,m):
    F=[1]+[0]*N
    T=[0]*(N+1)
    H=[[0]*(N+1) for _ in range(m+1)]
    H[0][0]=1
    for k in range(1,N+1):
        T[k]=sum(H[r][k-1] for r in range(min(m,k-1)+1))
        coeff=multiset_coeffs(T[k],N//k)
        for s in range(N,k-1,-1):
            F[s]+=sum(coeff[j]*F[s-j*k] for j in range(1,s//k+1))
        if k==1:
            assert F[1]==1
            for r in range(1,min(m,N)+1):H[r][r]=1
            continue
        coeff=multiset_coeffs(F[k],min(m,N//k))
        for r in range(min(m,N),0,-1):
            for j in range(1,min(r,(N-r)//(k-1))+1):
                delta=j*k; c=coeff[j]; src=H[r-j]; dst=H[r]
                lo=delta+r-j; hi=min(N,delta+(k-1)*(r-j))
                for s in range(lo,hi+1):
                    if src[s-delta]:dst[s]+=c*src[s-delta]
    return F,T


def audit(lo,hi,N=223):
    worst=None; worst_abs=None; max_ratio=None; checked=0
    for m in range(lo,hi+1):
        f,t=counts(N,m)
        assert f[:5]==[1,1,2,5,14]
        for n in range(12,N+1):
            gap=t[n]-2*f[n-1]
            assert 61403*gap>=1192*f[n-1], (m,n,gap,f[n-1])
            cand=(Fraction(gap,f[n-1]),m,n,gap,f[n-1])
            if worst is None or cand<worst:worst=cand
            ab=(gap,m,n)
            if worst_abs is None or ab<worst_abs:worst_abs=ab
            checked+=1
        for n in range(1,N+1):
            assert 1296*t[n] <= (3*1296-1)*f[n-1],(m,n)
            cand=(Fraction(t[n],f[n-1]),m,n)
            if max_ratio is None or cand>max_ratio:max_ratio=cand
        if m==3:assert t[11]-2*f[10]==-5
    print('caps',lo,hi,'max size',N,'PASS',checked,'minimum relative margin',worst,'minimum integer gap',worst_abs,'max ratio approx',float(max_ratio[0]),flush=True)
    return checked,worst

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--lo',type=int,default=3);p.add_argument('--hi',type=int,default=222);p.add_argument('--N',type=int,default=223);a=p.parse_args();audit(a.lo,a.hi,a.N)
