#!/usr/bin/env python3
"""Exact diagnostics for orbit-amplified prime-shell support."""
from fractions import Fraction as F
from math import comb, prod
from itertools import product
import random

def prime(p): return p>=2 and all(p%d for d in range(2,int(p**.5)+1))
def vp_fact(n,p):
    s=0
    while n: n//=p; s+=n
    return s
def shell(n,p):
    m=n//2-1
    return {n-2*(2*r+1) for r in range(m+1)
            if vp_fact(2*r,p)+vp_fact(2*(m-r),p)-vp_fact(r,p)-vp_fact(m-r,p)-vp_fact(m,p)==0}
def convolve(a,b):
    c={}
    for i,x in a.items():
        for j,y in b.items(): c[i+j]=c.get(i+j,0)+x*y
    return c
def check_pair():
    cases=0
    for n in range(12,65,4):
        m=n//2-1
        p=next(p for p in range(m//2+1,m) if p%2 and prime(p))
        A=2*(m-p); T=A-2
        assert all(abs(l)>A for l in shell(n,p))
        for s in range(n//2+1):
            v={0:1}
            for _ in range(n-2*s): v=convolve(v,{-1:1,1:1})
            for q in range(s+1):
                w=v
                for _ in range(s-q): w=convolve(w,{-2:3,0:14,2:3})
                for _ in range(q): w=convolve(w,{0:6,2:14})
                den=2**(n-2*s)*20**s
                assert sum(w.values())==den
                tail=F(sum(x for l,x in w.items() if l>T),den)
                mgf=F(1,3**(T//2))*F(4,3)**((n-2*s)//2)*F(6,5)**(s-q)*F(12,5)**q
                assert tail<=mgf
                assert 2*tail/F(2**q,2) <= 4*F(1,3**(T//2))*F(4,3)**((n-2*s)//2)*F(6,5)**s
                cases+=1
    return cases
def min_orbit_sizes(sizes):
    a={0:1}
    for h in sizes:
        b={}
        for j,c in a.items():
            for k in range(h//2+1):
                z=c*comb(h,k)
                b[j+k]=min(b.get(j+k,z),z)
        a=b
    return a
def exact_bound(sizes,b,p):
    n=sum(sizes); t=sum(h%2 for h in sizes); A=shell(n,p); m=n//2-1
    d=min_orbit_sizes(sizes)
    if t==0:
        return min((v+1)//2 for q,v in d.items() if q>=m-p)
    D=2**(t-1)
    C=sum(comb(t,k) for k in range(t+1) if (t-2*k)%4==2 and ((t-2*k)%p==0 or t-2*k in A))
    best=F(0)
    for q,size in d.items():
        f=sum(comb(t,k) for k in range(t+1) if (t-2*k-2*q)%4==2 and
              any(l in A for l in range(t-2*k-2*q,t-2*k+2*q+1,4)))
        best=max(best,F(f,D*size))
    if 1-F(b*C,D)<=0:return 0
    assert best>0
    x=(1-F(b*C,D))/best
    return -(-x.numerator//x.denominator)
def exact_count(sizes,rows):
    c=0
    for k in product(*(range(h+1) for h in sizes)):
        if sum(k)%2:continue
        ss=[h-2*a for h,a in zip(sizes,k)]
        if all(sum(x*y for x,y in zip(ss,r)) for r in rows):c+=prod(comb(h,a) for h,a in zip(sizes,k))
    assert c%2==0
    isolated=sum(all(sum(h*x*y for h,x,y in zip(sizes,r,z)) for z in rows) for r in rows)
    return c//2-isolated
def check_group():
    rng=random.Random(301165); cases=0; interval=0; positive=0
    for sizes in [(4,4,4),(6,2,2,2),(5,3,3,1),(3,3,2,2,2),(4,3,2,1,1,1),
                  (8,4,2,2),(5,3,3,3,1,1),(6,3,3,2,2),(5,5,4,3,3),(8,4,4,2,1,1)]:
        n=sum(sizes);m=n//2-1;p=next(p for p in range(m//2+1,m) if p%2 and prime(p))
        for _ in range(8):
            pool=[(1,)+r for r in product((-1,1),repeat=len(sizes)-1)
                  if sum(h for h,a in zip(sizes[1:],r) if a<0)%2==0]
            rng.shuffle(pool); rows=[(1,)*len(sizes)]+[r for r in pool if r!=(1,)*len(sizes)][:m-1]
            c=exact_count(sizes,rows); lb=exact_bound(sizes,len(rows),p)
            assert c>=lb,(sizes,rows,c,lb)
            cases+=1;positive+=lb>0
        t=sum(h%2 for h in sizes)
        if t==0:continue
        for k in product(*(range(h+1) for h in sizes)):
            if sum(k)%2:continue
            q=sum(min(a,h-a) for a,h in zip(k,sizes))
            sig=[1 if a<=h-a else -1 for a,h in zip(k,sizes)]
            for eps in product((-1,1),repeat=t):
                if sum(eps)%4!=2:continue
                it=iter(eps); S=[next(it) if h%2 else 0 for h in sizes]
                y=[(h-z)//2 for h,z in zip(sizes,S)]
                M=sum(z*a for z,a in zip(S,sig))
                dots={0}
                for h,a,b in zip(sizes,k,y):
                    local={h-2*(a+b-2*j) for j in range(max(0,a+b-h),min(a,b)+1)}
                    dots={x+z for x in dots for z in local}
                assert dots==set(range(M-2*q,M+2*q+1,4))
                assert (M-2*q)%4==2
                interval+=1
    return cases,positive,interval
if __name__=='__main__':
    print(dict(pair_tail_cases=check_pair(),group_cases=check_group()))
