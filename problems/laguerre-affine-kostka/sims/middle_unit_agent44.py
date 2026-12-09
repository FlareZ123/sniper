#!/usr/bin/env python3
"""Exact diagnostics for four-column middle-unit slack (Agent44).
Uses the companion allocation DP; the theorem is analytic, not cutoff-based.
"""
from endpoint_slack_agent44 import alloc, partitions, E, W, slacks, perm_data
from itertools import combinations_with_replacement, product
from math import comb
from fractions import Fraction
import argparse
import random


def degrees(a):
    p,q,r,s=a
    v=((p,q,r,s),(p+1,q-1,r,s),(p,q,r+1,s-1),(p+1,q-1,r+1,s-1))
    w=((p,q+1,r-1,s),(p+2,q-1,r-1,s),(p,q+1,r+1,s-2),(p+2,q-1,r+1,s-2))
    return v,w


def H(f,L,R):
    a,b,c,d=f
    return (a-L*b-R*c+L*R*d,L*b-L*R*d,R*c-L*R*d,L*R*d)


def checks(a,mu,profiles):
    v,w=degrees(a)
    cv,cw=tuple(alloc(mu,k) for k in v),tuple(alloc(mu,k) for k in w)
    if not cw[0]:
        assert not any(cw)
        return 0
    L,R=Fraction(cw[1],cw[0]),Fraction(cw[2],cw[0])
    assert cw[3]==cw[0]*L*R
    u=mu.count(4)
    p,q,r,s=(x-u for x in a)
    m=mu.count(2)+mu.count(3)
    A,B=p-m,q-m
    assert mu.count(3)==r+s-1
    assert A>=0 and B>=-1
    assert L==(Fraction(B*(B+1),(A+1)*(A+2)) if B>=0 else 0)
    assert R==(Fraction(s*(s-1),r*(r+1)) if s>=2 else 0)
    for rho in profiles:
        f,g=tuple(W(k,rho) for k in v),tuple(W(k,rho) for k in w)
        d=tuple(x-y for x,y in zip(f,g))
        assert min(H(d,L,R))>=0,(a,mu,rho,L,R,d)
        assert min(H(g,L,R))>=0
        value=sum((-1)**i*(cv[t]*f[t]-cw[t]*g[t]) for t,i in enumerate((0,1,1,2)))
        actual=sum(sign*alloc(mu,k)*W(k,rho) for ds,D,sign in perm_data(4)
                   if all(x<=y for x,y in zip(D,slacks(a,mu)))
                   for k in [tuple(x+y for x,y in zip(a,ds))])
        assert value==actual>=0
    return len(profiles)


def table_check():
    # Each difference is a polynomial of total degree <=4 in a,b,c,d.
    # Equality on the tensor product of five distinct integer values in each
    # variable proves the table as a polynomial identity by interpolation.
    # Use values 2..6 so shifted column degrees are nonnegative.
    for a,b,c,d in product(range(2,7),repeat=4):
        v,w=degrees((a,b,c,d))
        X,Y,Z=a-b+1,b-c+1,c-d+1
        table={2:(Y,X,Z,0),3:(Y*(a+d),X*(c+d-2),Z*(a+b+2),0),
               4:(d*Y*a,d*X*(c-2),Z*(b+2)*a,-3*X*Z)}
        for j,(f,i,h,k) in table.items():
            ds=tuple(E(p,j)-E(q,j) for p,q in zip(v,w))
            assert ds==(f,f+i,f+h,f+i+h+k)
    return 3*5**4


def run(nmax,random_cases):
    profiles=[()]+[(j,) for j in range(5)]+list(combinations_with_replacement(range(2,5),2))+[(3,4,3,4),(4,)*8,(2,)*8]
    count=active=high=full=0
    for N in range(4,nmax+1):
        for a in partitions(N,N):
            if len(a)!=4: continue
            for mu in partitions(N,4):
                d=slacks(a,mu)
                if min(d)<0 or d[1]!=1 or not alloc(mu,a): continue
                count+=1
                n=checks(a,mu,profiles)
                active+=n
                high+=d[0]>1 and d[2]>1
                full+=4 in mu
    # Larger scalar parameter ranges, generating only saturation-compatible
    # reduced heights and content multiplicities, with full-row shifts.
    rng=random.Random(4413920)
    tests=0
    for _ in range(random_cases):
        d=rng.randrange(0,200);c=d+rng.randrange(0,200)
        if c<1 or c+d<1: continue
        B=rng.randrange(-1,200); n2=rng.randrange(0,200)
        b=B+n2+c+d-1
        if b<c: continue
        a=b+rng.randrange(0,200)
        A=a-b+B
        if A<0: continue
        u=rng.randrange(0,100)
        heights=tuple(x+u for x in (a,b,c,d))
        v,w=degrees(heights)
        L=Fraction(B*(B+1),(A+1)*(A+2)) if B>=0 else Fraction(0)
        R=Fraction(d*(d-1),c*(c+1)) if d>=2 else Fraction(0)
        for rho in [(j,) for j in range(5)]+[(3,4,3,4),(4,)*8,(2,)*8]:
            f,g=tuple(W(k,rho) for k in v),tuple(W(k,rho) for k in w)
            assert min(H(tuple(x-y for x,y in zip(f,g)),L,R))>=0
            assert min(H(g,L,R))>=0
            tests+=1
    return count,active,high,full,tests


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--max-degree',type=int,default=28);p.add_argument('--random',type=int,default=10000)
    args=p.parse_args()
    print('polynomial table comparisons:',table_check(),flush=True)
    print('eligible contents, exact profiles, two-high contents, full-row contents, larger scalar profiles:',run(args.max_degree,args.random),flush=True)
    print('PASS',flush=True)
