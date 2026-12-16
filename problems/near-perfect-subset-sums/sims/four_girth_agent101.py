#!/usr/bin/env python3
"""Exact diagnostics for four-girth ternary Laplacian boundary theorem.
No external libraries. Normalized group presentations via delta=b-a.
The analytic theorem does not depend on these finite tests.
"""
from itertools import product
import argparse


def permutations(k,h,K):
    # group points i*a+j*delta; wrap adds K*delta.
    a=[];b=[]
    for i in range(k):
        for j in range(h):
            c=K if i+1==k else 0
            a.append(((i+1)%k)*h+(j+c)%h)
            b.append(((i+1)%k)*h+(j+c+1)%h)
    return a,b


def girth(k,h,K):
    return next(k*t for t in range(1,h+1) if (-K*t)%h<=k*t)


def ternary(f,a,b):
    return all(-1<=2*x-f[y]-f[z]<=1 for x,y,z in zip(f,a,b))


def expected(k,h,K):
    # pi(a)=1, pi(delta)=-2 mod 8. Respect presentation.
    if (2*h)%8 or (k+2*K)%8: return set()
    wave=(0,0,1,2,3,3,2,1)
    out=set()
    for shift in range(8):
        C=[wave[(i-2*j+shift)%8] for i in range(k) for j in range(h)]
        for M in (3,4):
            p=(0,1,M-1,M)
            out.add(tuple(p[c] for c in C))
    assert len(out)==16
    return out


def check_graphs(limit,brute):
    count=pos=cases=arrays=0
    for k in range(1,limit+1):
        for h in range(1,limit//k+1):
            d=k*h
            for K in range(h):
                g=girth(k,h,K)
                if d!=4*g: continue
                count+=1
                a,b=permutations(k,h,K)
                exp=expected(k,h,K)
                if exp:
                    pos+=1
                    assert d%8==0
                for f in exp:
                    assert ternary(f,a,b) and min(f)==0 and max(f) in (3,4)
                    M=max(f)
                    assert [f.count(x) for x in (0,1,M-1,M)]==[g]*4
                    z=[2*f[x]-f[a[x]]-f[b[x]] for x in range(d)]
                    assert z.count(1)==(g if M==3 else 2*g)
                if d<=brute:
                    cases+=1
                    got=set()
                    # At d=4g, the cardinality argument gives exactly four
                    # populated levels, each of size g. For any M>=5, a
                    # necessary middle edge forces 3-M<-1, so only 3,4.
                    for c in product(range(4),repeat=d):
                        if any(c.count(j)!=g for j in range(4)): continue
                        arrays+=1
                        for M in (3,4):
                            p=(0,1,M-1,M)
                            f=tuple(p[j] for j in c)
                            if ternary(f,a,b): got.add(f)
                    assert got==exp,(k,h,K,g,len(got),len(exp))
    print(f'PASS: {count} boundary presentations through d={limit}; {pos} positive; {cases} exhaustive cases, {arrays} four-colour arrays')


def kappa_expected(m):
    if m<=4: return set(range(m))
    if m==5: return {1,2,4}
    if m==6: return {1,4}
    return {4}


def check_group_classification(mmax):
    for m in range(1,mmax+1):
        got=set()
        for K in range(m):
            # presentation m*h=0, 8*a=K*h, b=h-a.
            # test every possible difference +/-8*t for length <2m.
            short=any(8*t+2*((-u*t)%m)<2*m
                      for t in range(1,(2*m-1)//8+1)
                      for u in (K,(8-K)%m))
            if not short: got.add(K)
        assert got==kappa_expected(m),(m,got,kappa_expected(m))
    print(f'PASS: explicit presentation classification through m={mmax}')


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--limit',type=int,default=128);p.add_argument('--brute',type=int,default=8);p.add_argument('--mmax',type=int,default=500)
    a=p.parse_args();check_graphs(a.limit,a.brute);check_group_classification(a.mmax)
