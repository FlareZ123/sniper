#!/usr/bin/env python3
"""Direct F2 regression for the linear-width dense extremal theorem."""
from itertools import combinations
from math import comb,isqrt
from random import Random
from importlib.machinery import SourceFileLoader
from pathlib import Path
D=Path(__file__).parent
p=SourceFileLoader('flag',str(D/'flag-betti-counterexample-agent25.py')).load_module() if (D/'flag-betti-counterexample-agent25.py').exists() else SourceFileLoader('flag',str(D/'check-counterexample-agent25.py')).load_module()

def target(c):
    b=(1+isqrt(1+8*(c+2)))//2
    return b,c+2-comb(b,2)

def join(n,c):
    b,d=target(c);A=list(range(b+1));v=b+1;L=list(range(b+2,n))
    H=set(combinations(A,2))|{(v,x) for x in L}|{(L[0],x) for x in L[1:d+1]}
    return H

def nonjoin(n,c):
    b,d=target(c);assert d>=1
    A=list(range(b+1));u=b+1;v=b+2;L=list(range(b+3,n))
    H=set(combinations(A,2))|{(0,u),(u,v)}|{(v,x) for x in L}|{(L[0],x) for x in L[1:d]}
    return H

def check(n,c):
    b,d=target(c)
    H=join(n,c);assert len(H)==n+c and p.components(n,H)==2 and p.beta(n,H)==b
    if d:
        H=nonjoin(n,c);assert len(H)==n+c and p.components(n,H)==1 and p.beta(n,H)==b
    # independent finite check on the join edge-cost bound for this parameter
    best=0
    for a in range(1,n):
        h=n-a
        for x in range(a):
            for y in range(h):
                if p.min_missing(a,x)+p.min_missing(h,y)<=n+c:best=max(best,x*y)
    assert best==b

def main():
    rng=Random(250036);cases=0;randoms=0;leafless=0
    for n in range(7,36):
        E=list(combinations(range(n),2))
        for c in range(-2,(n-9)//2+1):
            check(n,c);cases+=1;b,d=target(c)
            if n<=25:
                for _ in range(8):
                    H=set(rng.sample(E,n+c));val=p.beta(n,H);randoms+=1
                    assert val<=b
                    if val==b and p.components(n,H)==1:assert d>=1
                    degrees=[0]*n
                    for u,v in H:degrees[u]+=1;degrees[v]+=1
                    if min(degrees)>=2:assert val==0;leafless+=1
        # degree-two backbone plus c random chords, to exercise leafless lemma
        if n>=9:
            C={(i,i+1) for i in range(n-1)}|{(0,n-1)}
            for c in range((n-9)//2+1):
                H=C|set(rng.sample([e for e in E if e not in C],c));assert p.beta(n,H)==0;leafless+=1
    print('PASS',cases,'parameter construction/join bounds,',randoms,'arbitrary graphs,',leafless,'leafless tests')
if __name__=='__main__':main()
