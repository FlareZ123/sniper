#!/usr/bin/env python3
"""Exact diagnostics for A42's all-pair fixed-edge crossing theorem.

Only Python's standard library. The all-parameter theorem is proved in
edge-all-pairs-agent42.md; this finite diagnostic is not its proof.
"""
from fractions import Fraction as Q
from math import comb
from functools import lru_cache


def C(n, k):
    return comb(n, k) if 0 <= k <= n else 0


def T(i):
    return i*(i-1)//2


@lru_cache(None)
def A(i, t):
    return Q((2**i-1)*C(2*t-i-1, t-1), 4**t)


@lru_cache(None)
def B(i, t):
    return Q(C(2*t+i, t)-C(2*t, t), 4**t*2**(i+1))


def G(i,t):
    return A(i,t)+B(i,t)


def coin_phi(t, h):
    """Independent fair-coin boundary formula, no decrement summation."""
    p = Q(C(2*t,t),4**t)
    lower = Q(sum(C(2*t-h,k) for k in range(t,2*t-h+1)),2**max(2*t-h,0))
    upper = Q(sum(C(2*t+h,k) for k in range(t+1)),2**(2*t+h))
    return p*(1-Q(1,2**h))+lower+upper-Q(C(2*t-h,t),4**t)


def check(n=64):
    # The finite triangular cases are the only finite obligations in the proof.
    for i in range(1,7):
        t=T(i)+1
        assert 4*C(2*t+i,t)>=(i*(i+1)+4)*C(2*t,t)
    for i in range(2,10):
        a,c=T(i),T(i+1)+1
        assert A(i+1,c)*B(i,a)>B(i+1,a)*A(i,c)
    # Broader exact diagnostics of the triangular comparison, independent of
    # the exponential proof. Also verify the second mixed-sign inequality.
    for i in range(2,n+1):
        a,c=T(i),T(i+1)+1
        assert A(i+1,c)*B(i,a)>B(i+1,a)*A(i,c)
        if i>=3:
            assert B(i+1,c)*A(i,a)>A(i+1,a)*B(i,c)
    # Adjacent A/B mode, B likelihood-ratio order, direct fair-coin CDF.
    mode=ratios=coin=pair_steps=0
    phi={}
    for t in range(1,n+1):
        value=Q(1)
        for i in range(1,n+2):
            x,y=A(i,t),B(i,t)
            if t<T(i):
                assert A(i,t+1)>=x and B(i,t+1)>y
            if t>T(i):
                assert A(i,t+1)<=x and B(i,t+1)<=y
            mode+=1
            assert B(i+1,t+1)*y>B(i+1,t)*B(i,t+1)
            if i>=2 and t>=i:
                assert A(i+1,t+1)*x>A(i+1,t)*A(i,t+1)
            ratios+=1
            assert coin_phi(t,i)==value
            phi[t,i]=value
            coin+=1
            value-=x+y
    for a in range(1,n):
        for c in range(a+1,n+1):
            assert G(1,c)<G(1,a)
            for i in range(1,n+1):
                delta=G(i,c)-G(i,a)
                if delta>=0:
                    assert G(i+1,c)>G(i+1,a)
                # Coefficient sequence starts negative at h=2; once
                # nonnegative it is strictly positive at the next height.
                if i>=2 and phi[a,i]>=phi[c,i]:
                    assert phi[a,i+1]>phi[c,i+1]
                pair_steps+=1
            assert G(n+1,c)>G(n+1,a)
    print(f'PASS: 6 upper-mode and 8 forward-triangular finite proof obligations; '
          f'{mode} mode, {ratios} ratio, {coin} CDF, {pair_steps} ordered-pair height diagnostics (n={n}).')


if __name__=='__main__':
    check()
