#!/usr/bin/env python3
"""Drive exact GMP fixed-deficit gap and finite-exception certificates.

Compile prefix_bottom_gap_gmp_agent23.cpp and prefix_bottom_finite_gmp_agent23.cpp
with g++ -O3 -std=c++17 ... -lgmpxx -lgmp; pass the binaries below.
The pure Python replay provides the coefficient-norm bound, numerator
polynomials, Schur alternants, and large-rank cutoff.
"""
from prefix_bottom_higher_agent23 import alternants,schur,uniform_cutoff
from collections import defaultdict
from itertools import combinations
from functools import lru_cache
from pathlib import Path
from tempfile import TemporaryDirectory
import argparse,subprocess,time
from math import isqrt

@lru_cache(maxsize=3)
def base_poly(ts,tail):
    m=len(ts);p=m-len(tail)
    w,dp=alternants(ts)
    z=defaultdict(int)
    for (ds,e),val in dp.items():
        lam=tuple(d-i for i,d in reversed(list(enumerate(ds))))
        for x,mul in schur(lam).items():
            ep=e+sum(x[p:])
            ex=tuple(ep+sum(x[i:p]) for i in range(p))+(ep,)
            q=p*ep+sum((i+1)*v for i,v in enumerate(x[:p]))+sum(d*v for d,v in zip(tail,x[p:]))
            z[ex]+=mul*(val<<(w*q))
    return w,{k:v for k,v in z.items() if v}

def cert_cpp(ts,tail,binary):
    w,z=base_poly(ts,tail);dim=len(ts)-len(tail)+1
    assert 1<=dim<=10
    with TemporaryDirectory() as tmp:
        path=Path(tmp)/'gap.txt'
        with path.open('w') as f:
            print(w,dim,len(ts),sum(ts),len(z),file=f)
            for ex,v in z.items():
                assert all(0<=a<64 for a in ex)
                print(sum(a<<(6*i) for i,a in enumerate(ex)),format(v,'x'),file=f)
        out=subprocess.check_output([binary,str(path)],text=True).split()
    assert out[0]=='PASS'
    return list(map(int,out[1:]))

def cutoff_star(ts,K):
    m=len(ts);S=sum(ts);T=2*S;w=K-2;d=isqrt((T*w+11)//12)
    if 12*d*d<T*w:d+=1
    n=max(2*ts[0]+1,6)
    while True:
        mu12=12*sum((n-t)**2 for t in ts)-6*m*n*(n+1)-6*T*(n-1)
        if mu12>=12*w+n*(2*w+24*d) and 12*m*n>=24*S+6*m+6*T+2*w+24*d:
            return n,d
        n+=1

def cutoff_refined(ts,K,star=False):
    # Section 4 of prefix-bottom-gmp-extension-agent23.md.
    m=len(ts);S=sum(ts);S2=sum(t*t for t in ts);w=K-2
    d=isqrt((S*w+11)//12)
    if 12*d*d<S*w:d+=1
    n=max(2*ts[0]+1,(5*ts[0]+1)//2,6)
    while True:
        lam12=(6*m*n*(n+1)-6*sum(t*(t+1) for t in ts)
               if star else 3*m*n*n)
        mu12=12*sum((n-t)**2 for t in ts)-lam12-6*S*n-3*(S2-3*S)
        derivative=(12*m if star else 18*m)*n-30*S-(6*m if star else 0)-2*w-24*d
        if mu12>=12*w+n*(2*w+24*d) and derivative>=0:
            return n,d
        n+=1

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--deficits',required=True)
    p.add_argument('--tail',help='optional comma-separated above-first-row offsets; empty = none')
    p.add_argument('--gap-bin',default='./prefix_bottom_gap_cert')
    p.add_argument('--finite-bin',default='./prefix_bottom_finite_cert')
    p.add_argument('--skip-finite',action='store_true')
    p.add_argument('--star',action='store_true',help='absorb q^{-j(j+1)/2} column factors')
    p.add_argument('--refined',action='store_true',help='use sharper paired-denominator variance cutoff')
    a=p.parse_args()
    ts=tuple(map(int,a.deficits.split(',')))
    assert len(ts)>=2 and all(x>y for x,y in zip(ts,ts[1:])) and ts[-1]>=0
    gap=str(Path(a.gap_bin).resolve());fin=str(Path(a.finite_bin).resolve())
    st=time.monotonic();K=0;counts=[0,0,0,0];mx=0;patterns=0
    if a.tail is not None:
        tails=[tuple(map(int,a.tail.split(','))) if a.tail else ()]
    else:
        tails=[tail for l in range(min(len(ts)-1,ts[0])+1) for tail in combinations(range(1,ts[0]+1),l)]
    for tail in tails:
        assert len(tail)<len(ts) and tuple(sorted(set(tail)))==tail and all(1<=x<=ts[0] for x in tail)
        b,c,k,g,s,ma=cert_cpp(ts,tail,gap)
        patterns+=1;K=max(K,k);mx=max(mx,ma)
        counts=[x+y for x,y in zip(counts,[b,c,g,s])]
        print('TAIL',ts,tail,b,c,k,g,s,ma,flush=True)
    print('SYMBOLIC',ts,'patterns',patterns,'K',K,'leaves/splits/groups/suffix',counts,'offset',mx,flush=True)
    if a.tail is None and not a.skip_finite:
        N,d=(cutoff_refined(ts,K,a.star) if a.refined else (cutoff_star(ts,K) if a.star else uniform_cutoff(ts,K)))
        cmd=[fin,a.deficits,str(K),str(N)]
        if a.star:cmd += [str(ts[0]+1),'star']
        out=subprocess.check_output(cmd,text=True).split()
        assert out[0]=='PASS'
        print('FINITE',ts,'N,d',N,d,'minors,coeffs',*out[1:],'secs',round(time.monotonic()-st,2),flush=True)

if __name__=='__main__':main()
