#!/usr/bin/env python3
"""Independent exact and numerical diagnostics for the two-run critical tilt.
No external dependencies. Finite tests, not the analytic proof."""
from itertools import product
from collections import defaultdict
from math import exp, log, sqrt


def inversion(w):
    return sum((1-a)*b for i,a in enumerate(w) for b in w[i+1:])


def permutation(w):
    return tuple(i+1 for i,a in enumerate(w) if a) + tuple(i+1 for i,a in enumerate(w) if not a)


def exact_checks():
    checks=0
    for n in range(13):
        perms=defaultdict(list)
        sq=sum((2*i-n-1)**2 for i in range(1,n+1))
        assert 3*sq==n*(n*n-1)
        for w in product((0,1), repeat=n):
            s=[2*b-1 for b in w]
            L=sum((2*i-n-1)*x for i,x in enumerate(s,1))
            x=inversion(w)
            assert 8*x==n*n-sum(s)**2+2*L
            p=permutation(w)
            assert x==sum(a>b for i,a in enumerate(p) for b in p[i+1:])
            perms[p].append(x)
            checks+=1
        assert len(perms)==2**n-n
        assert len(perms[tuple(range(1,n+1))])==n+1
        assert all(len(v)==1 for p,v in perms.items() if p!=tuple(range(1,n+1)))
    return checks


def weighted_binary(n,beta):
    # DP by number of R letters (zeros). Appending L creates r inversions.
    # Normalize by 2 at every step to avoid overflow. Final = uniform-word mgf.
    q=beta/(n**1.5)
    factors=[exp(q*r) for r in range(n+1)]
    p=[1.0]
    for i in range(n):
        t=[0.0]*(i+2)
        for r,v in enumerate(p):
            t[r+1]+=v*0.5
            t[r]+=v*0.5*factors[r]
        p=t
    # For modest n and bounded beta this remains in floating-point range.
    # Identity has n extra word representations, each with weight one.
    total=sum(p)-n*2.0**(-n) if n<1074 else sum(p)
    return log(total)-beta*sqrt(n)/8

if __name__=='__main__':
    print('exact word/inversion/injectivity checks:',exact_checks())
    for beta in (1.,2.,-2.):
        print('beta=',beta,'target log correction=',beta*beta/96)
        for n in (100,400,1600):
            val=weighted_binary(n,beta)
            print('n=',n,'log ratio=',round(val,8))
