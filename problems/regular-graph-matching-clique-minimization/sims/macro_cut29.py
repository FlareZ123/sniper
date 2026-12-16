#!/usr/bin/env python3
"""Exact finite star-cut formula and numerical asymptotic diagnostic (A29).
No numeric asymptotic result is used as proof. Standard-library Fraction
and literal graph deletion check the polynomial identity for small n.
"""
from fractions import Fraction
from functools import lru_cache
from math import comb
import argparse


def C(n, r):
    return comb(n,r) if 0 <= r <= n else 0


def star_forbidden(n,k):
    m=(n-k-1)//2
    return [C(m,r)+(k+1)*C(m,r-1) for r in range(m+2)]


def star_deleted(n,k):
    m=(n-k-1)//2
    return [C(m,r) for r in range(m+1)]


def path_forbidden(n,k, deleted=False):
    m=(n-k-1)//2
    p=k+2
    path=[]
    for r in range(p//2+1):
        a=C(p-r,r)
        if deleted:
            a=(k-2*r)*a+2*C(p-r-1,r-1)
            assert a >= 0
        path.append(a)
    out=[0]*(len(path)+m)
    edge=[C(m,r) for r in range(m+1)]
    for j,a in enumerate(path):
        for r,b in enumerate(edge):
            out[j+r]+=a*b
    return out


def clique_values(n,z):
    q=[z*0+1,z*0+1]
    for j in range(2,n+1):
        q.append(q[-1]+(j-1)*z*q[-2])
    return q


def evaluate(n,k,z):
    assert n%2==0 and 1<=k<=n-1 and k%2==1
    q=clique_values(n+1,z)
    def comp(size, a):
        return sum(m*(-z)**r*q[size-2*r] for r,m in enumerate(a) if m)
    A=comp(n+1,star_forbidden(n,k))
    B=comp(n+1,path_forbidden(n,k))
    Ah=comp(n,star_deleted(n,k))
    Bp=comp(n,path_forbidden(n,k,True))
    return A*B+z*Ah*Bp,q[n]


def literal(n,k,z):
    N=n+1
    F1=[(0,j) for j in range(1,k+2)] + [(j,j+1) for j in range(k+2,N,2)]
    F2=[(j,j+1) for j in range(k+1)] + [(j,j+1) for j in range(k+2,N,2)]
    a=[0]*(2*N)
    for i,F in enumerate([F1,F2]):
        S=set(F)
        for u in range(N):
            for v in range(u+1,N):
                if (u,v) not in S:
                    x,y=i*N+u,i*N+v
                    a[x]|=1<<y; a[y]|=1<<x
    for p in range(1,k+1):
        x,y=0,N+p
        a[x]|=1<<y; a[y]|=1<<x
    assert all(v.bit_count()==n-1 for v in a)
    @lru_cache(None)
    def Z(mask):
        if not mask:return Fraction(1)
        bit=mask&-mask; u=bit.bit_length()-1
        rest=mask^bit
        val=Z(rest); choices=a[u]&rest
        while choices:
            b=choices&-choices;choices^=b
            val+=z*Z(rest^b)
        return val
    return Z((1<<(2*N))-1)


def exact_small():
    cases=0
    for n in range(2,12,2):
        for k in range(1,n,2):
            for z in [Fraction(1,3),Fraction(1),Fraction(5,4)]:
                p,q=evaluate(n,k,z)
                assert p==literal(n,k,z),(n,k,z,p,literal(n,k,z))
                cases+=1
    print('Exact literal vertex-deletion checks:',cases)


def numeric():
    import mpmath as mp
    mp.mp.dps=70
    for n in [64,128,256,512,1024,2048,4096]:
        # choose odd k nearest 3n/8
        k=min(range(1,n,2),key=lambda j:abs(j-3*n/8))
        a=mp.mpf(k)/n;s=mp.mpf(1)/250
        z=4*n/(mp.log(8*n)+s)**2
        p,q=evaluate(n,k,z)
        exact=n*(mp.log(p)-2*mp.mpf(n+1)/n*mp.log(q))
        predicted=mp.log(2)-mp.mpf('0.5')+a*(1-a)/2-(1-a)*mp.exp(-s)/2
        print(n,k,mp.nstr(exact,12),mp.nstr(predicted,12),mp.nstr(exact-predicted,12))

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--numeric',action='store_true');args=ap.parse_args()
    exact_small()
    if args.numeric:numeric()
