#!/usr/bin/env python3
"""Exact population certificates for five/six residue classes (NumPy integers)."""
from itertools import combinations
from math import comb, isqrt
import numpy as np


def prime(p):
    return p >= 2 and all(p % d for d in range(2, isqrt(p) + 1))


def populations(s):
    # The weighted Cauchy-Davenport inequality gives t <= 4s+2+4/(s-2).
    top = 4*s+2+4//(s-2)
    blocks = []
    for t in range(17, top+1):
        a = np.array([np.diff((0,)+cuts+(t,))
                      for cuts in combinations(range(1, t), s-1)], dtype=np.int16)
        assert len(a) == comb(t-1, s-1)
        blocks.append(a)
    a = np.concatenate(blocks)
    cap = 3*a.sum(axis=1, dtype=np.int16)-5
    return a, cap


def weights(a):
    s = a.shape[1]
    pairs = [(i,j) for i in range(s) for j in range(i,s)]
    w = np.stack([np.maximum(0,a[:,i]+a[:,j]-(3 if i==j else 1))
                  for i,j in pairs])
    return pairs, w


def path_certificate(a, cap, pairs, w):
    s = a.shape[1]
    dp = {}
    for k,(i,j) in enumerate(pairs):
        if i==j==0:
            dp[i,j] = w[k]
            continue
        prev = []
        if i: prev.append(dp[i-1,j])
        if j>i: prev.append(dp[i,j-1])
        dp[i,j] = w[k]+(prev[0] if len(prev)==1 else np.maximum(*prev))
    gap = dp[s-1,s-1]-cap
    assert np.all(gap>0)
    print('PATH',s,'profiles',len(a),'minimum gap',int(gap.min()),flush=True)


def orbit_patterns(s,p,pairs):
    seen, patterns = set(), set()
    orbits = 0
    for z in combinations(range(2,p),s-2):
        x = (0,1)+z
        if x in seen: continue
        orbits += 1
        # All affine images containing 0 and 1 arise from an ordered pair.
        for i,j in combinations(range(s),2):
            v = pow((x[j]-x[i])%p,-1,p)
            seen.add(tuple(sorted(((u-x[i])*v)%p for u in x)))
            seen.add(tuple(sorted(((x[j]-u)*v)%p for u in x)))
        by_sum = {}
        for k,(i,j) in enumerate(pairs):
            by_sum.setdefault((x[i]+x[j])%p,[]).append(k)
        patterns.add(tuple(sorted(tuple(g) for g in by_sum.values())))
    assert len(seen)==comb(p-2,s-2)
    return orbits,patterns


def modular_certificate(s,p,a,cap,pairs,w):
    orbits,patterns = orbit_patterns(s,p,pairs)
    best = 32767
    for pattern in patterns:
        val = np.zeros(len(a), dtype=np.int16)
        for group in pattern:
            if len(group)==1: val += w[group[0]]
            else: val += np.maximum.reduce(w[list(group)],axis=0)
        gap = val-cap
        assert np.all(gap>0), (s,p,pattern,a[np.flatnonzero(gap<=0)[0]])
        best = min(best,int(gap.min()))
    print('MOD',s,p,'orbits',orbits,'patterns',len(patterns),'profiles',len(a),
          'minimum gap',best,flush=True)


def main():
    for s in (5,6):
        a,cap = populations(s)
        pairs,w = weights(a)
        # Every weight <= 2t, and sums of <= 21 weights are < 32767.
        assert 2*int(a.sum(axis=1).max())*len(pairs)<32767
        path_certificate(a,cap,pairs,w)
        for p in range(2*s-1,2**(s-1)+1):
            if prime(p): modular_certificate(s,p,a,cap,pairs,w)
    print('PASS')


if __name__=='__main__': main()
