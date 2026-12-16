#!/usr/bin/env python3
"""Exact diagnostics for bounded residual and arbitrary-disparity fixed-leg theorem."""
from fractions import Fraction as F
from itertools import product,combinations
from math import comb,factorial
from random import Random
from functools import lru_cache


def conv(a,b,cap=None):
    n=len(a)+len(b)-1
    if cap is not None: n=min(n,cap+1)
    out=[0]*n
    for i,x in enumerate(a):
        for j,y in enumerate(b[:max(0,n-i)]):out[i+j]+=x*y
    return out


def cap_checks():
    checks=0
    for c in (1,2):
        p=[comb(c,i) for i in range(c+1)]; rows=[p]
        for _ in range(90): rows.append(conv(rows[-1],[1,1,1]))
        for s in range(90):
            a,b=rows[s:s+2]
            for h in range(1,len(a)):
                m=F(h*a[h],a[h-1]);assert s-h<=m<=s+h+1
                if h+3<len(b):assert -5<=F((h+3)*b[h+3],b[h+2])-m<=4;checks+=1
                checks+=1
    return checks


def leg_checks():
    H=[[1],[1,1],[1,2]]
    for L in range(3,501):
        a=[0]*((2*L+1)//3+1)
        for p,d in ((H[L-1],0),(H[L-2],1),(H[L-3],2)):
            for i,x in enumerate(p): a[i+d]+=x
        H.append(a)
    rows=0
    for L in range(1,501):
        J=[0]+H[L-2] if L>=2 else [0]
        A=H[L-1]
        K=[(A[i] if i<len(A) else 0)+(J[i] if i<len(J) else 0) for i in range(max(len(A),len(J)))]
        for p in (H[L],K):
            a=p[::-1];d=len(a)-1
            for k in range(1,d):
                assert 300*(k+1)*a[k]**2>=(300*(k+1)+1)*a[k-1]*a[k+1]
                rows+=1
            for k in range(1,d+1):
                if p is H[L]:assert a[k]*k**3<=4*L**3*a[k-1]
    return rows


def residue(b,ell,lo,hi):
    return {k:F(ell**(3*k+b),factorial(3*k+b)) if 3*k+b>=0 else F(0) for k in range(lo,hi+1)}


def rprod(bs,ls,cap):
    a={0:F(1)}
    for b,l in zip(bs,ls):
        z=residue(b,l,-3,cap+3);out={}
        for i,x in a.items():
            for j,y in z.items():
                if x and y and i+j<=cap+2:out[i+j]=out.get(i+j,F(0))+x*y
        a=out
    return [a.get(s,F(0)) for s in range(-2,cap+1)]


def limit_checks():
    tests=0;cap=8
    for delta in range(3):
        for bs in ((delta,delta+1,delta+2),(delta,delta-1)):
            for a,b in combinations(bs,2):
                p,q=rprod([a],[1],cap),rprod([b],[1],cap)
                for i in range(1,len(p)-1):
                    assert p[i]*q[i]>=p[i-1]*q[i+1] and p[i]*q[i]>=p[i+1]*q[i-1];tests+=1
    for d,e in product(range(3),repeat=2):
        offsets=[(d,e),(d+2,e-1),(d+1,e-1),(d+2,e-2)]
        for ls in product((1,2,5,20),repeat=2):
            ps=[rprod(b,ls,cap) for b in offsets]
            for p,q in combinations(ps,2):
                for i in range(1,len(p)-1):
                    assert p[i]*q[i]>=p[i-1]*q[i+1] and p[i]*q[i]>=p[i+1]*q[i-1],(d,e,ls,i)
                    tests+=1
    return tests


@lru_cache(None)
def C(s,c,h):
    if s<0 or h<0 or h>2*s+c:return 0
    return sum(comb(c,t)*comb(s,b)*comb(s-b,h-t-2*b)
               for t in range(min(c,h)+1)
               for b in range(min(s,(h-t)//2)+1)
               if h-t-2*b<=s-b)


def states(L,r):
    d=(2*L+1)//3
    if r<0 or r>d:return (0,0,0)
    s=L-d+r;h=2*L+1-3*d+3*r
    a=C(s,1,h)
    if L==1:return (a,1 if r==1 else 0,0)
    return (a,C(s-1,2,h-1),C(s-1,1,h-1))


def global_checks():
    rng=Random(161284)
    rows=0;cases=0
    for t in range(3,9):
        for trial in range(15):
            ls=[rng.randint(1,25) if rng.random()<.35 else rng.randint(100,3000) if rng.random()<.7 else rng.randint(100000,1000000) for _ in range(t)]
            ls[0]=rng.randint(100000,1000000)
            cap=18;U=K=J=[1]
            for L in ls:
                a,b,c=map(list,zip(*(states(L,r) for r in range(cap+2))))
                U=conv(U,a,cap+1);K=conv(K,b,cap+1);J=conv(J,c,cap+1)
            V=[k-j for k,j in zip(K,J)]
            b=[V[0]]+[U[r]+V[r+1] for r in range(cap+1)]
            for i in range(1,len(b)-1):
                assert b[i]**2>b[i-1]*b[i+1],(ls,i)
                rows+=1
            cases+=1
    return cases,rows


if __name__=='__main__':
    print('cap checks:',cap_checks())
    print('uniform local curvature rows:',leg_checks())
    print('limiting synchronization rows:',limit_checks())
    print('disparate spiders, strict tail determinants:',global_checks())
