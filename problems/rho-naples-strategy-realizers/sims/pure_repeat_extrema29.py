#!/usr/bin/env python3
"""Exact all-repeat (m=r) fixed-lucky-support optimization for two pivots.

The dynamic program counts literal destination histories, not just reachable
states.  No numerical approximations or random search.
"""
from functools import lru_cache
from itertools import product
from math import comb
import argparse


def C(n, k):
    return comb(n, k) if 0 <= k <= n else 0


def crossing(a, b, c, i, j):
    """Contribution of the (i+j+1)-st request emptying the middle gap."""
    s = a + b + c - i - j - 1
    assert b > 0 and s >= 0
    low = max(0, i-a, b-1-j)
    high = min(i, b-1, b-1-j+c)
    return sum(C(i, x)*C(j, b-1-x)*C(s, a-i+x)
               for x in range(low, high+1))


def path_count(a, b, c, word):
    assert len(word) == a+b+c
    if b == 0:
        return C(a+c, a)
    i = j = count = 0
    for p in word:
        count += crossing(a, b, c, i, j)
        if p == 0:
            i += 1
        else:
            j += 1
    return count


def optimum(a, b, c):
    """Return exact count and an optimal fixed pivot word, not an adaptive policy."""
    m = a+b+c
    if b == 0:
        return C(m, a), (0,)*m
    D = [[0]*(m+1-i) for i in range(m+1)]
    choice = [[0]*(m+1-i) for i in range(m+1)]
    for t in range(m-1, -1, -1):
        for i in range(t+1):
            j = t-i
            l, r = D[i+1][j], D[i][j+1]
            D[i][j] = crossing(a,b,c,i,j) + max(l,r)
            choice[i][j] = 0 if l >= r else 1
    w = []
    i = j = 0
    for _ in range(m):
        p = choice[i][j]
        w.append(p)
        if p == 0:
            i += 1
        else:
            j += 1
    return D[0][0], tuple(w)


def maximum(m):
    best = (-1, None, None)
    for a in range(m+1):
        for b in range(m-a+1):
            c = m-a-b
            # Reflection is exact, with simultaneous exchange of pivot labels.
            if a < c:
                continue
            z, w = optimum(a,b,c)
            if z > best[0]:
                best = (z, (a,b,c), w)
    return best


def literal_count(m, gaps):
    """Independent exact mask recursion on the original real vacancy ranks."""
    assert len(gaps) <= m
    @lru_cache(None)
    def go(t, holes):
        if t == len(gaps):
            return 1
        g = gaps[t]
        left = holes & ((1 << g)-1)
        right = holes & ~((1 << g)-1)
        total = 0
        if left:
            total += go(t+1, holes ^ (1 << (left.bit_length()-1)))
        if right:
            total += go(t+1, holes ^ (right & -right))
        return total
    return go(0, (1 << m)-1)


def check_small(limit=8, depth_limit=6):
    tests = opt_tests = depth_tests = 0
    for m in range(1, limit+1):
        brute = 0
        for a in range(m+1):
            for b in range(m-a+1):
                c = m-a-b
                local = 0
                for word in product((0,1), repeat=m):
                    gaps = tuple(a if p == 0 else a+b for p in word)
                    q = literal_count(m,gaps)
                    assert q == path_count(a,b,c,word), (m,a,b,c,word,q)
                    local = max(local,q)
                    tests += 1
                q,w = optimum(a,b,c)
                assert q == local and path_count(a,b,c,w) == q
                opt_tests += 1
                brute = max(brute,local)
        assert maximum(m)[0] == brute
    for m in range(1, depth_limit+1):
        reached = {k:0 for k in range(1,m+1)}
        for t in range(m):
            for gaps in product(range(m+1), repeat=t):
                g = sorted(gaps)
                predicted = all(i <= z <= m-t+i-1 for i,z in enumerate(g,1))
                observed = literal_count(m,gaps) == (1 << t)
                assert predicted == observed, (m,gaps,predicted,observed)
                if observed:
                    for k in range(max(1,len(set(gaps))),m+1):
                        reached[k] = t
                depth_tests += 1
        assert all(reached[k] == m*k//(k+1) for k in reached)
    # Near-full threshold for every m>=3: descending distinct gaps then repeat
    # the largest of them; precisely one of 2^(m-1) binary prefixes is missing.
    for m in range(3,19):
        gaps = tuple(range(m-2,0,-1)) + (m-2, m-2)
        assert len(gaps)==m
        assert literal_count(m,gaps) == (1 << (m-1))-1
    print(f'PASS {tests} literal two-pivot words, {opt_tests} fixed-gap optima, '
          f'{depth_tests} full-depth words, and 16 near-full witnesses', flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--check', action='store_true')
    parser.add_argument('--max-m', type=int, default=30)
    args = parser.parse_args()
    if args.check:
        check_small()
    for m in range(1,args.max_m+1):
        z,(a,b,c),w = maximum(m)
        assert path_count(a,b,c,w)==z
        if m<=20:
            assert literal_count(m,tuple(a if p==0 else a+b for p in w))==z
        print(m,z,(a,b,c),''.join('AB'[p] for p in w),flush=True)
