#!/usr/bin/env python3
"""Exact arithmetic and small-code diagnostics; not an unbounded proof."""
from fractions import Fraction
from itertools import combinations
from math import isqrt, comb

def directed(a,b):
    return max((a & ~b).bit_count(), (b & ~a).bit_count())

def B(a,s):
    return Fraction(4*a*(s-1),s+2)

def ceilq(x):
    return -(-x.numerator // x.denominator)

def bound(N,a):
    assert N>=4 and 1<=a<N
    best=N+ceilq(B(a,isqrt(N)))
    opt=None
    for s in range(2,isqrt(N)+1):
        M=max(Fraction(N+s*s,2),N-a)
        for r in range(1,(N-1).bit_length()):
            assert 2**r<N
            z=ceilq(min(2*N+B(a,s)-M,(r+1)*N-comb(r+1,2)*(s*s-1)))
            if z>best:
                best,opt=z,(s,r)
    return best,opt

def code_regression():
    cases=0
    for L in range(1,5):
        for k in range(2,min(5,2**L)+1):
            for words in combinations(range(2**L),k):
                a=min(directed(x,y) for x,y in combinations(words,2))
                if a==0:
                    continue
                for s in range(2,isqrt(k)+1):
                    bins=[[] for _ in range(s)]
                    for w in words:
                        bins[min(s-1,w.bit_count()*s//(L+1))].append(w)
                    group=max(bins,key=len)
                    q=len(group)
                    assert q>=s
                    D=max(w.bit_count() for w in group)-min(w.bit_count() for w in group)
                    assert D<=L//s
                    dist=sum((x^y).bit_count() for x,y in combinations(group,2))
                    assert (2*a-D)*q*(q-1)//2<=dist<=L*q*q//4
                    assert L>=B(a,s)
                    cases+=1
    return cases

def incidence_regression(t):
    d=4*t
    masks=[s<<(4*j) for j in range(t) for s in (3,7,11,12,13,14)]
    for s in masks:
        assert 0<s<2**d
        if d<=12:
            assert sum((x&s).bit_count()%2 for x in range(2**d))==2**(d-1)
    return 2**d,len(masks)*2

if __name__=='__main__':
    print('small binary code cases:',code_regression())
    for t in (1,3,5):
        N,m=incidence_regression(t)
        n,p=bound(N,N//2-1)
        print(f't={t} N={N} Y={m} bound={n} ratio={n/N:.8f} parameters={p}')
    print('PASS')
