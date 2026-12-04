#!/usr/bin/env python3
"""Finite exact diagnostics for the current proof (not a proof of all orders)."""
from collections import defaultdict, Counter
from fractions import Fraction as F
from itertools import product, combinations
from math import comb, factorial, prod
import random


def poly_flow(n, edges, N):
    # Coefficients of product (N+t z_u/z_v)^N(N+t z_v/z_u)^N.
    a = {(0,)*n: 1}
    for i, j, t in edges:
        h = [comb(N,k)*N**(N-k)*t**k for k in range(N+1)]
        c = {m:sum(h[k]*h[k-m] for k in range(max(0,m),min(N,N+m)+1))
             for m in range(-N,N+1)}
        b = defaultdict(int)
        for d, w in a.items():
            for m, z in c.items():
                e = list(d); e[i] += m; e[j] -= m
                b[tuple(e)] += w*z
        a = dict(b)
    return a


def slices_and_mean():
    rng = random.Random(2204); lc=mlr=means=0
    for n in (3,4):
        for trial in range(8):
            edges = [(i,j,rng.randint(1,5)) for i,j in combinations(range(n),2)
                     if j==i+1 or rng.randrange(2)]
            N=3; z=poly_flow(n,edges,N)
            for d, w in z.items():
                assert w == z[tuple(-x for x in d)]
                for i,j in combinations(range(n),2):
                    dp=list(d);dm=list(d);dp[i]+=1;dp[j]-=1;dm[i]-=1;dm[j]+=1
                    assert w*w>=z.get(tuple(dp),0)*z.get(tuple(dm),0);lc+=1
            for u,v in combinations(range(n),2):
                for k in range(n):
                    if k in (u,v):continue
                    for d in product(range(-2,3),repeat=n-2):
                        other=[j for j in range(n) if j not in (u,v)]
                        if abs(sum(d))>3:continue
                        def sl(incr):
                            a={}
                            for x in range(-12,13):
                                e=[0]*n
                                for j,w in zip(other,d):e[j]=w
                                e[k]+=incr;e[u]=x;e[v]=-sum(e)
                                a[x]=z.get(tuple(e),0)
                            return a
                        a,b=sl(0),sl(1)
                        if not any(a.values()) or not any(b.values()):continue
                        for x,y in combinations(range(-11,12),2):
                            assert b[x]*a[y]>=b[y]*a[x]
                            assert a[x+1]*b[y]>=a[y+1]*b[x]
                            mlr+=2
            for i,j,t in edges:
                rest=poly_flow(n,[e for e in edges if e[:2]!=(i,j)],N)
                single=poly_flow(2,[(0,1,t)],N)
                for d in z:
                    den=num=0
                    for m in range(-N,N+1):
                        e=list(d);e[i]-=m;e[j]+=m
                        w=single[(m,-m)]*rest.get(tuple(e),0)
                        den+=w;num+=m*w
                    assert den==z[d]
                    D=sum(max(0,k) for k in d)
                    assert abs(num)<=D*den;means+=1
    return lc,mlr,means


def best_check():
    checks=0
    for n in (2,3,4):
        for length in range(n,9):
            walks=Counter()
            for w in product(range(n),repeat=length):
                if len(set(w))!=n or any(w[k]==w[(k+1)%length] for k in range(length)):continue
                m=[0]*(n*n)
                for k in range(length):m[w[k]*n+w[(k+1)%length]]+=1
                walks[tuple(m)]+=1
            for m, count in walks.items():
                occ=[sum(m[i*n+j] for j in range(n)) for i in range(n)]
                tau=0
                for parents in product(range(n),repeat=n-1):
                    par={i:parents[i-1] for i in range(1,n)}
                    if any(par[i]==i for i in par):continue
                    ok=True
                    for i in par:
                        seen=set()
                        while i:
                            if i in seen:ok=False;break
                            seen.add(i);i=par[i]
                        if not ok:break
                    if ok:tau+=prod(m[i*n+par[i]] for i in par)
                assert F(count,length)==F(tau*prod(factorial(k-1) for k in occ),prod(factorial(k) for k in m))
                checks+=1
    return checks


def constant_check():
    # In the balanced-amplitude region the loss bound is affine in P/N.
    count=0
    for p,q in product(range(1,15),repeat=2):
        r=p+q+3
        K=p*q*(r+2*(r+1)*(p+q-2))
        for ratio in [F(1,2*q),F(2*p),F(1),F(3,2),F(2,3)]:
            if F(1,2*q)<=ratio<=2*p:
                loss=r*p*q+(r+1)*((p-1)*q*ratio+(q-1)*p/ratio)
                assert loss<=K;count+=1
    return count

if __name__=='__main__':
    print('log concavity, slice MLR, exact finite conditional means:',slices_and_mean())
    print('Euler BEST coefficient checks:',best_check())
    print('global loss bound rational checks:',constant_check())
    print('PASS')
