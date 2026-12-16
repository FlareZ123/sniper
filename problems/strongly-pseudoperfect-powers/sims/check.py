#!/usr/bin/env python3
"""Independent exact checker; no solver, no external dependencies."""
import json
from math import gcd,prod,isqrt
from pathlib import Path

def expand(M,R):
    assert len(R)==len(set(R))
    assert all(0<d<=isqrt(M) and M%d==0 for d in R)
    S={x for d in R for x in (d,M//d)}
    assert len(S)==sum(1 if d*d==M else 2 for d in R)
    return S

def check(M,S,endpoint=True):
    assert M>0 and all(d>0 and M%d==0 and M//d in S for d in S)
    assert sum(S)==2*M
    if endpoint:assert 1 in S and M in S

def esp(a,R):
    S=expand(a,R)
    assert 1 not in S and a not in S and sum(S)==a-1
    S|={1,a};check(a,S);return S

def uniform(M,p,data,L):
    c,A,R=data;A=set(A);T=expand(M,R)
    assert L>=1 and gcd(M,p)==1 and p>1
    assert 1 in A and all(d>0 and M%d==0 for d in A)
    assert sum(A)==p*c and sum(M//d for d in A)+c==2*M
    assert sum(T)==(p-1)*c
    S=A|{p**L*(M//d) for d in A}|{p**i*d for i in range(1,L) for d in T}
    assert len(S)==2*len(A)+(L-1)*len(T)
    check(M*p**L,S);return S

def sandwich(a,E,b,F):
    check(a,E);check(b,F)
    A=E-{1,a};B=F-{1,b};N=a*a*b
    S={1,N}|A|{a*d for d in B}|{a*b*d for d in A}
    assert len(S)==2+2*len(A)+len(B)
    check(N,S);return N,S

def main():
    rows=json.loads(Path(__file__).with_name('certificates.json').read_text())
    assert len(rows)==9 and len({(m,p) for m,p,*_ in rows})==9
    tests=0
    for m,p,factors,sq,cu in rows:
        assert prod(a for a,R in factors)==m
        E=[(a,esp(a,R)) for a,R in factors]
        for r,data in [(2,sq),(3,cu)]:
            c,A,R=data;assert len(A)==len(set(A)) and c>0
            for L in range(1,11):uniform(m**r,p,data,L);tests+=1
        for e in range(1,5):
            for k in range(2,11):
                r=2 if k%2==0 else 3;N=m**r*p**(e*k)
                S=uniform(m**r,p,sq if r==2 else cu,e*k)
                for _ in range((k-r)//2):
                    for a,F in E:N,S=sandwich(a,F,N,S)
                assert N==(m*p**e)**k;check(N,S);tests+=1
    n=163920;m,p=240,683
    A=[2,3,4,5,6,8,10,15,16,20,24,30,40,60,80,120,240]
    S=set(A)|{p*(m//d) for d in A};check(n,S,False);assert 1 not in S
    x=1;target=n-1;mask=(1<<(target+1))-1
    for d in range(2,isqrt(n)+1):
        if n%d==0:
            w=d+n//d if d*d<n else d
            x=(x|(x<<w))&mask
    assert not (x>>target&1)
    print(f'PASS: 18 uniform certificates, 10 ESP factors, {tests} finite reconstruction diagnostics; 163920 SP/non-ESP exact.')
if __name__=='__main__':main()
