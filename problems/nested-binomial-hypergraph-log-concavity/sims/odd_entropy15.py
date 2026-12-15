#!/usr/bin/env python3
"""Exact diagnostics for the entropy tangent and fixed-odd-t asymptotic.
The limit theorem is analytic, not inferred from these finite samples.
"""
from math import comb
from fractions import Fraction as Q


def Hsign(t, y):
    """Sign of (t-1)y log(1+1/y)-log(1+y), exact integer comparison."""
    a,b=y.numerator,y.denominator
    A=(t-1)*a
    left=(a+b)**A*b**b
    right=a**A*(a+b)**b
    return (left>right)-(left<right)


def maximizer(t,d):
    """Exact global maximizer of log(p_n)/n for positive integer n.

    Once B(n)>=t*d, log p is concave on the real tail by the proof.
    After the ratio p_n**(1/n) first fails to increase there,
    it cannot increase again. No floating log comparison is used.
    """
    def p(n): return comb(d+comb(t+n,t)-1,d)
    bestn=1;bestp=p(1);n=1;pn=bestp
    while True:
        q=p(n+1)
        if q**bestn>bestp**(n+1):
            bestn,bestp=n+1,q
        if comb(t+n,t)>=t*d and pn**(n+1)>=q**n:
            return bestn,n
        n,pn=n+1,q


def main():
    # Brackets deliberately modest so the exact powers remain small.
    for t,lo,hi in [(3,5235,5236),(5,51546,51547),(7,399415,399416)]:
        assert Hsign(t,Q(lo,1000))==1
        assert Hsign(t,Q(hi,1000))==-1
        assert Q(lo,1000)>t-1
        print('PASS tangent bracket t=',t,str(Q(lo,1000)),str(Q(hi,1000)),flush=True)
    count=0
    for t in (3,5,7):
        for d in (32,128,512,2048):
            n,last=maximizer(t,d)
            assert 1<=n<=last+1
            print('PASS exact maximizer',t,d,n,'tail stopping index',last,flush=True)
            count+=1
    print('PASS',count,'exact global finite entropy maximizers')


if __name__=='__main__':
    main()
