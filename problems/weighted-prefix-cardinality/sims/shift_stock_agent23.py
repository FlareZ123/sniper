#!/usr/bin/env python3
"""Exact diagnostics for A23's fixed-rank-shift and scalar barrier theorems.

No numerical probability tests are used. Positive profiles satisfy their
all-bias Kraft inequality by construction (convex mixture of type-complete
layers, or a literal prefix construction); the analytic theorem is not a
finite computation. Barrier certificates use a point-mass inequality proved
in the manuscript and exact conditional hypergeometric arithmetic.
"""
from fractions import Fraction
from math import comb, isqrt
from collections import Counter


def min_length(d, t, G):
    # k >= 1024 G^2 (d+t)^(3t/(3t-1)); exact integer comparison.
    a, b = 3*t, 3*t-1
    target = (1024*G*G)**b * (d+t)**a
    lo, hi = 0, 1
    while hi**b < target:
        hi *= 2
    while lo+1 < hi:
        m = (lo+hi)//2
        if m**b >= target:
            hi = m
        else:
            lo = m
    return hi


def row(n):
    out = [1]
    for r in range(n):
        out.append(out[-1]*(n-r)//(r+1))
    return out


def check_profile(profile, t, G):
    """All rows through the final demand; all later rows follow by Pascal."""
    profile = {k:v for k,v in profile.items() if v}
    assert profile
    for (j,b),m in profile.items():
        assert 0 <= b < j and m <= comb(j,b)
        assert j >= min_length(b,t,G)
    lo = min(j for j,b in profile)
    hi = max(j for j,b in profile)
    count = 0
    for n in range(lo,hi+1):
        full = row(n)
        used = Counter()
        for (j,b),m in profile.items():
            if j <= n:
                for z,coeff in enumerate(row(n-j)):
                    used[b+t+z] += G*2**t*m*coeff
        assert all(0<=r<=n and v<=full[r] for r,v in used.items())
        count += n+1
    return count


def mixture(d,t,G,span=4):
    # At every selected length use at most 1/(span+1) of each literal type.
    # Hence each layer has Bernoulli mass <=1/(span+1) at every bias.
    k = min_length(d,t,G)
    if d == 0:
        return {(k,0):1}
    return {(k+i,b):comb(k+i,b)//(span+1)
            for i in range(span+1) for b in range(d+1)}


def complete_marker(d,t,G):
    # a^k, plus all selected types in distinct literal prefix subtrees
    # b a^i b, 0<=i<=2; these four prefixes are mutually incomparable.
    assert d>=2
    k=min_length(d,t,G)
    h={(k,0):1}
    for i in range(3):
        L=k+i
        h[L,d]=comb(L-i-2,d-2)
    return h


def suffix_types(s, q):
    # Radius >=2 sqrt(s q), using integer arithmetic only.
    mean=q*s
    ceil_var=(mean.numerator+mean.denominator-1)//mean.denominator
    radius=2*(isqrt(ceil_var)+1)
    return [u for u in range(s+1) if abs(Fraction(u)-mean)<=radius]


def falling_array(a,L):
    out=[1]
    for i in range(L):
        out.append(out[-1]*(a-i))
    return out


def barrier(t,den):
    # q=1/den, L >= 2/(2q)^t. The word types are chosen to make
    # each layer's conditional suffix event probability >=3/4.
    q=Fraction(1,den)
    need=2/(2*q)**t
    L=(need.numerator+need.denominator-1)//need.denominator
    types=[suffix_types(s,q) for s in range(L+1)]
    Ntypes=sum(map(len,types))
    R=max(16*Ntypes*Ntypes, 2*L+t+1)
    n=den*R
    assert den>=4 and L<=R//2 and n-R>=L
    # For every source type (j,b), b>=R/2 and b/j<=1/2. Thus the
    # maximum Bernoulli mass of a type is <=2/sqrt(R). Summed over
    # Ntypes, <=1/2 by the exact certificate below.
    assert 16*Ntypes*Ntypes<=R
    for s,us in enumerate(types):
        j=n-s
        assert all(2*(R-u)>=R and 2*(R-u)<=j for u in us)
    fr,fa,fn=(falling_array(x,L) for x in (R,n-R,n))
    sums=Fraction(0)
    for s,us in enumerate(types):
        prob=Fraction(sum(comb(s,u)*fr[u]*fa[s-u] for u in us),fn[s])
        assert prob>=Fraction(3,4)
        sums+=prob
    ratio=Fraction(2**t)
    for i in range(1,t+1):
        ratio*=Fraction(R+i,n-R-i+1)
    deficit=ratio*sums
    assert deficit>1
    print(f'barrier t={t} q=1/{den} n={n} B~{R} layers={L+1} types={Ntypes} '
          f'normalized shift stock={float(deficit):.6f} all-bias mass<=1/2')
    return L+1,Ntypes


def main():
    rows=0
    tests=0
    for d,t,G in [(0,1,1),(1,1,1),(2,1,1),(3,1,1),(0,2,1),
                  (2,2,1),(2,3,1),(0,1,2),(1,1,2)]:
        rows+=check_profile(mixture(d,t,G),t,G)
        tests+=1
    for d,t,G in [(2,1,1),(3,2,1)]:
        rows+=check_profile(complete_marker(d,t,G),t,G)
        tests+=1
    print(f'positive profiles={tests} exact rank-row cells={rows} PASS')
    layers=types=0
    for t,den in [(1,64),(1,16),(2,16),(2,8),(3,8),(4,4)]:
        a,b=barrier(t,den); layers+=a;types+=b
    print(f'barriers=6 exact layers={layers} type certificates={types} PASS')


if __name__=='__main__':
    main()
