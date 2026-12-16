#!/usr/bin/env python3
"""Finite diagnostics for the random-graph endpoint proof, no asymptotic inference."""
import argparse
import math
import random
from fractions import Fraction

def graph(n, rng):
    edges=[(u,v) for u in range(n) for v in range(u+1,n) if rng.getrandbits(1)]
    adj=[0]*n
    for u,v in edges: adj[u]|=1<<v;adj[v]|=1<<u
    ec=[0]*(1<<n)
    for mask in range(1,1<<n):
        lo=mask&-mask;u=lo.bit_length()-1;rest=mask^lo
        ec[mask]=ec[rest]+(adj[u]&rest).bit_count()
    return edges,ec

def moments_cumulant(n,ec,q,cap=None):
    """Set-partition moment/cumulant recurrence in a squarefree algebra."""
    N=1<<n
    F=[q**(-ec[s]) if cap is None or s.bit_count()<=cap else 0 for s in range(N)]
    C=[0]*N
    for s in range(1,N):
        lo=s&-s;rest=s^lo;a=F[s]
        sub=(rest-1)&rest if rest else -1
        while sub>=0:
            a-=C[sub|lo]*F[rest^sub]
            if sub==0:break
            sub=(sub-1)&rest
        C[s]=a
    return C[-1]

def reliability_polynomial(n,ec):
    N=1<<n;P=[None]*N
    for s in range(1,N):
        a=[1]+[0]*ec[s];lo=s&-s;rest=s^lo
        sub=(rest-1)&rest if rest else -1
        while sub>=0:
            u=sub|lo;v=rest^sub;d=ec[s]-ec[u]-ec[v]
            for i,b in enumerate(P[u]):a[d+i]-=b
            if sub==0:break
            sub=(sub-1)&rest
        P[s]=a
    return P[-1]

def evalpoly(p,x):
    a=0
    for b in reversed(p):a=a*x+b
    return a

def hpoly(p,n):
    a=p[:]
    for _ in range(n-1):
        b=[];carry=0
        for x in a[:-1]:carry+=x;b.append(carry)
        assert a[-1]+carry==0
        a=b
    return a

def main():
    import sympy as sp
    parser=argparse.ArgumentParser()
    parser.add_argument('--max-n',type=int,default=9)
    parser.add_argument('--samples',type=int,default=20)
    parser.add_argument('--seed',type=int,default=411210)
    args=parser.parse_args()
    rng=random.Random(args.seed);x=sp.symbols('q')
    for n in range(4,args.max_n+1):
        connected=parity_agree=0;counts={};errors=[]
        for _ in range(args.samples):
            edges,ec=graph(n,rng);m=len(edges);p=reliability_polynomial(n,ec)
            if not any(p):continue
            connected+=1
            h=sp.Poly.from_list(hpoly(p,n)[::-1],x,domain=sp.ZZ)
            k=h.count_roots(-1,0);counts[k]=counts.get(k,0)+1
            parity_agree+=k==((m-n+1)%2)
            q=Fraction(-1,1)
            c=moments_cumulant(n,ec,q)
            assert q**m*c==evalpoly(p,q)
            small=(-1)**(n-1)*moments_cumulant(n,ec,q,n//2)/math.factorial(n-1)
            edgeprod=(1-1/n)**(math.comb(n,2)-m)*(1+1/n)**m
            errors.append(abs(small-edgeprod))
        print(n,connected,parity_agree,counts,'mean_abs_small_product_error',
              sum(errors)/len(errors) if errors else None,flush=True)
if __name__=='__main__':main()
