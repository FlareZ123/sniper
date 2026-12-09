#!/usr/bin/env python3
"""Independent exact diagnostics for digit-envelope and unique-maximizer theorems."""
from math import comb, factorial
from random import Random
from rank2_near_power_agent23 import per3, v2, constructed

def s(x): return x.bit_count()
def J(x): return x.bit_length()-1

def D(x): return max(2*s(x), s(x)+J(x)) if x else 0
def Q(u): return 2*u-s(u)

def envelope(h):
    candidates=[(D(h), h)]
    for t in range(h.bit_length()):
        if h>>t&1:
            u=(h&((1<<t)-1))+1
            candidates.append((D(h-u)-Q(u),h-u))
    M=max(t[0] for t in candidates)
    xs=sorted(x for val,x in candidates if val==M)
    if s(h)==h.bit_length():
        assert M==D(h) and xs==[h]
    else:
        gain=max([0]+[t-2*((h&((1<<t)-1))+1)-v2((h&((1<<t)-1))+1)
                      for t in range(h.bit_length()) if h>>t&1])
        assert M==D(h)+gain
    return M,xs

def witness(h,x,eps):
    b=x if s(x)>=J(x) else (1<<J(x))-1
    a=2*(h-b)+eps
    return a,b,b

def valuation_balanced(a,b):
    return 2*(b-s(b))+a-s(a)+v2(constructed(a,b))

def main():
    # Full bit-carry maximum versus all splits of N.
    for N in range(1,2049):
        assert max(s(i)+s(N-i) for i in range(N+1))==s(N)+max(0,J(N)-v2(N+1))
    for h in range(1,4097):
        M,xs=envelope(h)
        brute=max(D(x)-Q(h-x) for x in range(h+1))
        assert M==brute and xs==[x for x in range(h+1) if D(x)-Q(h-x)==brute]
    # Explicit witnesses, direct exact binomial polynomial (not valuation expansion).
    witnesses=0
    for h in range(1,513):
        M,xs=envelope(h)
        if len(xs)!=1: continue
        x=xs[0]
        for eps in (0,1):
            if eps and x%2==0: continue
            a,b,c=witness(h,x,eps)
            assert valuation_balanced(a,b)==2*h+eps-M,(h,x,eps,a,b)
            witnesses+=1
    # Include sparse higher exponents where direct polynomial remains small.
    rng=Random(23017)
    for _ in range(100):
        j=rng.randrange(8,51); q=rng.randrange(0,j//2)
        h=(1<<j)+q
        M,xs=envelope(h)
        if len(xs)!=1 or xs[0]==h: continue
        x=xs[0]
        for eps in (0,1):
            a,b,c=witness(h,x,eps)
            assert valuation_balanced(a,b)==2*h+eps-M
            witnesses+=1
    # Exhaustive small graph profile for bound and extra odd cancellation.
    fac=[factorial(i) for i in range(164)]
    profiles=0; orders=0
    for h in range(1,81):
        M,xs=envelope(h)
        for eps in (0,1):
            n=2*h+eps
            best=float('inf')
            for a in range(n//3+1):
                for b in range(a,(n-a)//2+1):
                    c=n-a-b
                    best=min(best,v2(per3(a,b,c,fac)))
                    profiles+=1
            assert best>=n-M
            if len(xs)==1:
                x=xs[0]
                if eps==0 or x%2: assert best==n-M
                else:
                    assert best>=n-M+1
                    if s(h)==J(h): assert best==n-M+1
            orders+=1
    print(f'PASS 2048 carry maxima, 4096 full digit envelopes, {witnesses} explicit exact witnesses, {orders} orders / {profiles} tripartite profiles')

if __name__=='__main__': main()
