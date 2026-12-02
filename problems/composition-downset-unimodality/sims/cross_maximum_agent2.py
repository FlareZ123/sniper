#!/usr/bin/env python3
"""Independent exact regression for two-valued rank equivalence.

Enumerates every sorted run multiset in the stated finite box, not embeddings.
The greedy earliest-position recurrence independently constructs each F.
The theorem is analytic; this census is only a regression check.
"""
from collections import defaultdict
from functools import lru_cache
from itertools import combinations_with_replacement
import argparse

@lru_cache(maxsize=24000)
def rank(w):
    if not w:
        return (1,)
    f = [1] + [0] * sum(w)
    lower = 0
    for i, a in enumerate(w):
        if a <= lower:
            continue
        tail = rank(w[i+1:])
        # Unique earliest feasible position for each first letter.
        for j in range(lower+1, a+1):
            for k, c in enumerate(tail):
                f[j+k] += c
        lower = a
    return tuple(f)

def host(r, m, a):
    w = []
    for i, t in enumerate(a):
        if i:
            w.append(m)
        w.extend([r]*t)
    return tuple(w)

def canonical(r, m, a):
    # Agent32's fixed-maximum normal form; reduce its flat types to units.
    a = tuple(sorted(a))
    if r > 1 and max(a) <= 1:
        r, a = 1, tuple(r*t for t in a)
    elif r > 1 and r == m-1 and max(a) <= 2:
        z = []
        for t in a:
            z.extend((m-2, 0) if t == 2 else (r*t,))
        r, a = 1, tuple(z)
    if r == 1:
        q = a.count(m)
        a = tuple(sorted([t for t in a if t != m] + [0]*(2*q)))
    return r, m, a

def class_key(r, m, a):
    r, m, a = canonical(r, m, a)
    if r == 1:
        if a == (0, 0):
            return ('flat', m)
        if a == (0, 0, 0):
            return ('rectangle', m, m+1)
        if len(a) == 2 and a[0] == 0 < a[1]:
            return ('rectangle', *sorted((m, a[1]+1)))
        if m >= 5 and m % 2 == 1:
            s = (m-1)//2
            if a == (s-1, s):
                return ('exception', s)
    elif m == 2*r and a == (0, 2):
        return ('exception', r)
    return ('fixed', r, m, a)

def main():
    p = argparse.ArgumentParser()
    p.add_argument('--max-part', type=int, default=13)
    p.add_argument('--max-runs', type=int, default=7)
    p.add_argument('--max-run', type=int, default=9)
    p.add_argument('--max-weight', type=int, default=60)
    a = p.parse_args()
    key_by_rank, rank_by_key = {}, {}
    maxima = defaultdict(set)
    kinds = defaultdict(int)
    cnt = 0
    for n in range(1, a.max_weight+1):
        f = (1,)*(n+1)
        key = ('flat', n)
        key_by_rank[f] = key
        rank_by_key[key] = f
        maxima[key].add(1)
    for m in range(2, a.max_part+1):
        for r in range(1, m):
            for k in range(2, a.max_runs+1):
                for runs in combinations_with_replacement(range(a.max_run+1), k):
                    if r*sum(runs)+m*(k-1) > a.max_weight:
                        continue
                    f = rank(host(r,m,runs))
                    key = class_key(r,m,runs)
                    assert key_by_rank.setdefault(f,key) == key, (r,m,runs,key,key_by_rank[f])
                    assert rank_by_key.setdefault(key,f) == f, (r,m,runs,key)
                    maxima[key].add(m)
                    cnt += 1
    for key, ms in maxima.items():
        if len(ms) > 1:
            kinds[key[0]] += 1
    # Unbounded formulas sampled separately at larger capacities; no reliance
    # on the bounded profile census to establish equality.
    for r in range(2,61):
        assert rank((2*r,r,r)) == rank((1,)*(r-1)+(2*r+1,)+(1,)*r)
    for m in range(2,35):
        for n in range(m+1,80):
            assert rank((m,)+(1,)*(n-1)) == rank((n,)+(1,)*(m-1))
        assert rank((m,m)) == rank((m+1,)+(1,)*(m-1))
    print('profiles',cnt,'keys',len(rank_by_key),'cross-maximum classes',dict(kinds))
    print('PASS: exhaustive box, 59 exceptional pairs, 33 equal-part pairs, 2013 rectangular pairs')

if __name__ == '__main__':
    main()
