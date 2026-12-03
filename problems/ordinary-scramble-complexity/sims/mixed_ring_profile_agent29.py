#!/usr/bin/env python3
"""Finite diagnostic of the analytic mixed star/clique ring profile."""
from itertools import combinations
from functools import lru_cache
from propagation_barrier_agent29 import data, components


def threshold_five(n, stars):
    adj = data(n)
    for i in range(n):
        if not (stars >> i & 1):
            a, b = 3*i+1, 3*i+2
            adj[a] |= 1 << b
            adj[b] |= 1 << a
    domains = {frozenset(p for _,p in components(adj,H)
                         if p.bit_count() >= 2)
               for H in combinations(range(3*n),4)}
    # A domain containing another domain is redundant.
    minimal = []
    for d in sorted(domains,key=len):
        if not any(e <= d for e in minimal):
            minimal.append(d)

    @lru_cache(None)
    def solve(D):
        if not D:
            return True
        if not D[0]:
            return False
        for p in D[0]:
            # Select projection p. Every domain containing p is satisfied.
            # The other domains retain precisely its compatible projections.
            new = {tuple(q for q in d if p&q) for d in D if p not in d}
            if solve(tuple(sorted(new,key=lambda d:(len(d),d)))):
                return True
        return False
    return solve(tuple(sorted((tuple(sorted(d)) for d in minimal),
                              key=lambda d:(len(d),d))))


def replay():
    total=0
    for n in range(3,9):
        full=(1<<n)-1
        count=0
        for s in range(1<<n):
            if s != min(((s<<i)|(s>>(n-i)))&full for i in range(n)):
                continue
            expected = s.bit_count() < 4 if n==4 else s.bit_count() <= 5
            assert threshold_five(n,s)==expected,(n,s)
            count+=1
        total+=count
        print(n,count,'rotation classes PASS')
    print('TOTAL',total,'PASS')

if __name__=='__main__':
    replay()
