#!/usr/bin/env python3
"""Exact certificate for UP4, UL4, GP4, and reusable weighted-row generator.

No dependency beyond Python 3. Counts roots via Descartes subdivision in the
positive projective coordinate; an unresolved interval never passes.
"""
from math import comb, gcd
from functools import reduce
import argparse


def trim(p):
    p = list(p)
    while len(p) > 1 and p[-1] == 0:
        p.pop()
    return p


def add(a,b,c=1):
    p = list(a)+[0]*max(0,len(b)-len(a))
    for i,x in enumerate(b): p[i]+=c*x
    return trim(p)


def mul(a,b):
    p = [0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): p[i+j]+=x*y
    return trim(p)


def power1(k):
    return [(-1)**j*comb(k,j) for j in range(k+1)]


def weighted(m,B,N):
    D = [[(-1)**j*comb(m,j)*x for x in power1(j//2)] for j in range(m+1)]
    W = [[1]]
    for n in range(1,N+1):
        p = [0]
        if n<=m and n%2==0:
            h=n//2
            c=comb(m,n) if B=='P' else (-1)**h*comb(m//2,h)
            p=[c*x for x in power1(h)]
        for j in range(1,min(n,m)+1): p=add(p,mul(D[j],W[n-j]),-1)
        assert all(x>=0 for x in p),(m,B,n,p)
        W.append(p)
    return W


def variation(p):
    signs = [1 if a>0 else -1 for a in p if a]
    return sum(a!=b for a,b in zip(signs,signs[1:]))


def shift2(p):
    # Coefficient list for p(1+2*x), exact integer operations.
    p=list(p); d=len(p)-1
    for k in range(d-1,-1,-1):
        for j in range(k,d): p[j]+=p[j+1]
    return [a<<j for j,a in enumerate(p)]


def reduce2(p):
    q=min((abs(x)&-abs(x)).bit_length()-1 for x in p if x)
    return [x>>q for x in p]


def certificate(p):
    p=trim(p)
    assert p!=[0]
    z=0
    while len(p)>1 and p[0]==0: p=p[1:];z+=1
    d=len(p)-1
    p=[(-1)**i*x for i,x in enumerate(p)]
    g=reduce(gcd,p)
    p=[x//g for x in p]
    roots=0; splits=0; maxdepth=0; repeated=0
    stack=[(p,0)]
    while stack:
        q,depth=stack.pop()
        v=variation(q)
        if v==0: continue
        if v==1: roots+=1; continue
        if depth>=2048 or splits>=500000:
            raise AssertionError(('unresolved interval',depth,splits))
        splits+=1; maxdepth=max(maxdepth,depth)
        right=shift2(q)
        mult=0
        while mult<len(right)-1 and right[mult]==0: mult+=1
        roots+=mult
        if mult>1: repeated+=1
        left=trim(shift2(q[::-1])[::-1])
        right=trim(right[mult:])
        stack.append((reduce2(left),depth+1))
        stack.append((reduce2(right),depth+1))
    assert roots==d and repeated==0,(d,roots,repeated,z)
    return d,z,splits,maxdepth


def four_rows(N):
    w={(m,B):weighted(m,B,N) for m in (2,3,4) for B in ('P','L')}
    for n in range(4,N+1):
        for B in ('P','L'):
            w2,w3,w4=[w[m,B][n] for m in (2,3,4)]
            p=add(add(add(w4,w3,-2),w2,-(2*n-4)),[4*n-6])
            assert all(x>=0 and x%8==0 for x in p)
            yield n,'U'+B,[x//8 for x in p]
        if n>=5:
            w2,w3,w4=[w[m,'P'][n] for m in (2,3,4)]
            p=add(add(add(w4,w3,-4),w2,-(2*n-12)),[8*n-28])
            assert all(x>=0 and x%4==0 for x in p)
            yield n,'GP',[x//4 for x in p]


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--N',type=int,default=119)
    args=ap.parse_args();count=roots=splits=maxdepth=0
    for n,tag,p in four_rows(args.N):
        d,z,s,h=certificate(p)
        # Degree may be below maximum in genuinely tiny feasible rows.
        if tag=='UL': assert z==1
        else: assert z==0
        count+=1;roots+=d;splits+=s;maxdepth=max(maxdepth,h)
    print(f'N={args.N}; rows={count}; distinct negative roots={roots}; subdivisions={splits}; max split depth={maxdepth}; zero/degree/exact divisibility PASS')


if __name__=='__main__': main()
