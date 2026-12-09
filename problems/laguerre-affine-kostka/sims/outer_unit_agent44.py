#!/usr/bin/env python3
"""Exact diagnostics for four-column outer-unit slack (Agent44)."""
from endpoint_slack_agent44 import alloc, partitions, E, W, slacks, perm_data
from itertools import combinations_with_replacement, product
from math import comb
import random
import argparse


def degrees(a):
    p,q,r,s=a
    v=((p,q,r,s),(p+1,q-1,r,s),(p,q,r+1,s-1),(p+1,q-1,r+1,s-1))
    w=((p,q+1,r-1,s),(p+1,q+1,r-2,s),(p,q+2,r-1,s-1),(p+1,q+2,r-2,s-1))
    return v,w


def H(f,C):
    a,b,c,d=(x*y for x,y in zip(f,C))
    return (a-b-c+d,b-d,c-d,d)


def binom(n,k):
    return comb(n,k) if 0<=k<=n else 0


def ratio_check(a,mu,cw):
    u=mu.count(4)
    a,b,c,d=(x-u for x in a)
    n1,n,n3=mu.count(1),mu.count(2),mu.count(3)
    p,q=b-n3,c-n3
    left=n1+n+n3-a
    if d==1 and left==1:
        C=( (n1+n+n3+n*(n1+n3))*binom(n,q-1)
               +n1*n3*binom(n+2,q)+n*(n-1)*binom(n-2,q-2),
            n*binom(n-1,q-2)+n3*binom(n+1,q-1),
            n*binom(n-1,q-2)+n1*binom(n+1,q-1),binom(n,q-2))
        assert C==cw,(a,mu,cw,C)
        assert cw[0]>=3*cw[1]+2*cw[2]
        if cw[3]: assert min(cw[1],cw[2])>=4*cw[3]
    elif d==0 and left==1:
        C=(n1*binom(n+1,q-1)+n*binom(n-1,q-2),binom(n,q-2),0,0)
        assert C==cw
        assert cw[0]>=3*cw[1]
    elif d==1 and left==0:
        C=(n*binom(n-1,q-1)+n3*binom(n+1,q),0,binom(n,q-1),0)
        assert C==cw
        assert cw[0]>=3*cw[2]
    else:
        assert d==0 and left==0 and not any(cw[1:])


def checks(a,mu,profiles):
    v,w=degrees(a)
    cv,cw=tuple(alloc(mu,k) for k in v),tuple(alloc(mu,k) for k in w)
    if not cw[0]:
        assert not any(cw)
        return 0
    ratio_check(a,mu,cw)
    for rho in profiles:
        f,g=tuple(W(k,rho) for k in v),tuple(W(k,rho) for k in w)
        assert min(H(tuple(x-y for x,y in zip(f,g)),cw))>=0,(a,mu,rho,cw,f,g)
        assert min(H(g,cw))>=0
        value=sum((-1)**i*(cv[t]*f[t]-cw[t]*g[t]) for t,i in enumerate((0,1,1,2)))
        actual=sum(sign*alloc(mu,k)*W(k,rho) for ds,D,sign in perm_data(4)
                   if all(x<=y for x,y in zip(D,slacks(a,mu)))
                   for k in [tuple(x+y for x,y in zip(a,ds))])
        assert value==actual>=0
    return len(profiles)


def table_check():
    for a,b,c,d in product(range(2,7),repeat=4):
        v,w=degrees((a,b,c,d));Y=b-c+1
        table={2:(1,2,2,3),3:(a+d,2*(a+d+1),2*(a+d-1),3*(a+d)),
               4:(a*d,2*d*(a+1),2*a*(d-1),3*(a+1)*(d-1))}
        for j,t in table.items():
            assert tuple(E(p,j)-E(q,j) for p,q in zip(v,w))==tuple(Y*x for x in t)
    return 3*5**4


def run(nmax,random_cases):
    profiles=[()]+[(j,) for j in range(5)]+list(combinations_with_replacement(range(2,5),2))+[(3,4,3,4),(4,)*8,(2,)*8]
    count=active=high=full=long=0
    for N in range(4,nmax+1):
        for a in partitions(N,N):
            if len(a)!=4: continue
            for mu in partitions(N,4):
                d=slacks(a,mu)
                if min(d)<0 or d[0]>1 or d[2]>1 or not alloc(mu,a): continue
                count+=1
                active+=checks(a,mu,profiles)
                high+=d[1]>1
                full+=4 in mu
                long+=d[1]>=3 and alloc(mu,degrees(a)[1][3])>0
    rng=random.Random(4413921)
    tests=0
    for _ in range(random_cases):
        # Construct reduced shapes with compatible total and near-full first
        # column, then add a common full-row shift. Use closed binomial formulas
        # rather than allocation DP for large parameters.
        p=rng.randrange(0,200);q=rng.randrange(0,p+1);n3=rng.randrange(0,200);n1=rng.randrange(0,200)
        d=rng.randrange(0,2);left=rng.randrange(0,2)
        b,c=p+n3,q+n3
        n=p+q+d-left
        if n<0 or c<1 or c<d: continue
        a=n1+n+n3-left
        if a<b: continue
        u=rng.randrange(1,100)
        v,w=degrees(tuple(x+u for x in (a,b,c,d)))
        if d==1 and left==1:
            C=((n1+n+n3+n*(n1+n3))*binom(n,q-1)+n1*n3*binom(n+2,q)+n*(n-1)*binom(n-2,q-2),
               n*binom(n-1,q-2)+n3*binom(n+1,q-1),n*binom(n-1,q-2)+n1*binom(n+1,q-1),binom(n,q-2))
        elif d==0 and left==1:
            C=(n1*binom(n+1,q-1)+n*binom(n-1,q-2),binom(n,q-2),0,0)
        elif d==1 and left==0:
            C=(n*binom(n-1,q-1)+n3*binom(n+1,q),0,binom(n,q-1),0)
        else:
            C=(binom(n,q-1),0,0,0)
        for rho in [(j,) for j in range(5)]+[(3,4,3,4),(4,)*8,(2,)*8]:
            f,g=tuple(W(k,rho) for k in v),tuple(W(k,rho) for k in w)
            assert min(H(tuple(x-y for x,y in zip(f,g)),C))>=0
            assert min(H(g,C))>=0
            tests+=1
    return count,active,high,full,long,tests


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--max-degree',type=int,default=30);p.add_argument('--random',type=int,default=10000)
    args=p.parse_args()
    print('polynomial table comparisons:',table_check(),flush=True)
    print('eligible contents, exact profiles, high-middle contents, full-row contents, active long cycles, larger scalar profiles:',run(args.max_degree,args.random),flush=True)
    print('PASS',flush=True)
