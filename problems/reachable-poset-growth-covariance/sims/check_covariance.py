#!/usr/bin/env python3
"""Exact labelled-poset checks for reachable covariance; finite regression only."""
from collections import Counter
from functools import lru_cache
from itertools import product
from math import comb

@lru_cache(None)
def ideals(c):
    return tuple(s for s in range(1 << len(c))
                 if all(not (s >> i & 1) or not (p & ~s)
                        for i, p in enumerate(c)))

@lru_cache(None)
def sub(c, s):
    js = [i for i in range(len(c)) if s >> i & 1]
    return tuple(sum(1 << k for k, j in enumerate(js) if c[i] >> j & 1)
                 for i in js)

@lru_cache(None)
def maxima(c):
    u = 0
    for p in c: u |= p
    return tuple(i for i in range(len(c)) if not u >> i & 1)

@lru_cache(None)
def posets(n):
    if n == 0: return ((),)
    return tuple(c + (s,) for c in posets(n - 1) for s in ideals(c))

def check_commutator(c):
    # This arbitrary positive weight is isotype invariant, not necessarily covariant.
    a = lambda p: 1 + len(p)**2 + sum(x.bit_count() for x in p)**2
    z = sum(a(sub(c, s)) for s in ideals(c))
    d_u, u_d = Counter(), Counter()
    for s in ideals(c):
        d = c + (s,)
        for i in maxima(d):
            d_u[sub(d, ((1 << len(d)) - 1) ^ (1 << i))] += a(sub(c, s))
    for i in maxima(c):
        d = sub(c, ((1 << len(c)) - 1) ^ (1 << i))
        for s in ideals(d):
            u_d[d + (s,)] += a(sub(d, s))
    u_d[c] += z
    # For natural labels, unmatched orders can occur: append then delete vs
    # delete then append are in the same induced natural order, so literal equality holds.
    assert d_u == u_d, (c, d_u, u_d)

families = ((1,0,0,0,0,0,0),(1,3,0,0,0,0,0),
            (1,0,2,0,0,0,0),(1,0,0,5,0,0,0),
            (1,0,3,0,2,0,1),(1,1,1,1,1,1,1),
            (1,2,4,8,16,32,64),(1,4,1,0,3,2,5))

def check_family(t):
    @lru_cache(None)
    def w(c):
        n, m = len(c), len(maxima(c))
        return sum(comb(n-m,j)*t[m+j] for j in range(n-m+1))
    @lru_cache(None)
    def support(c):
        return all(w(sub(c, p)) > 0 for p in c)
    @lru_cache(None)
    def a(c):
        return w(c) if support(c) else w(c) + len(c) + 1
    lam = [sum(comb(n,j)*t[j] for j in range(n+1)) for n in range(7)]
    total = live = survivors = 0
    for n in range(7):
        for c in posets(n):
            total += 1
            J = ideals(c)
            assert sum(w(sub(c,s)) for s in J) == lam[n]
            assert support(c) == all(a(sub(c,p)) > 0 for p in c)
            assert support(c) == all(any(t[k]>0 for k in range(len(maxima(sub(c,p))),p.bit_count()+1)) for p in c)
            if not support(c): continue
            live += 1
            m = maxima(c)
            weights = [(s,a(sub(c,s))) for s in J]
            assert sum(v for s,v in weights)==lam[n]
            # Number of old maximal vertices still maximal after the birth.
            if n:
                assert sum(v*sum(not s>>i&1 for i in m) for s,v in weights)==len(m)*lam[n-1]
            for b in range(1<<len(m)):
                T = sum(1<<i for j,i in enumerate(m) if b>>j&1)
                assert sum(v for s,v in weights if not s&T)==lam[n-b.bit_count()]
                survivors += 1
    return total, live, survivors

def main():
    counts = [len(posets(n)) for n in range(7)]
    print('Naturally labelled posets:', counts)
    nc = 0
    for n in range(6):
        for c in posets(n): check_commutator(c); nc += 1
    print('Commutator checks:', nc)
    results = [check_family(t) for t in families]
    print('Family checks (states, reachable states, survivor-subset identities):', results)
    print('Totals:',tuple(map(sum,zip(*results))))

if __name__ == '__main__': main()
