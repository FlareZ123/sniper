#!/usr/bin/env python3
"""Exact diagnostics for the height-capped common-cut estimate.

No finite computation is used as a premise of the asymptotic theorem.
"""
from collections import defaultdict
from functools import lru_cache
from itertools import permutations
from math import comb, factorial
from fractions import Fraction


def colors(pi):
    c = []
    for i, a in enumerate(pi):
        c.append(1 + max((c[j] for j in range(i) if pi[j] > a), default=0))
    return tuple(c)


def arrangement_count(pi):
    """Fixed decreasing opening order; opening j requires all pending
    earlier closing ranks to exceed pi[j]. Each middle emits one pending i."""
    r = len(pi)
    cap = max(colors(pi), default=0)

    @lru_cache(None)
    def go(j, pending):
        assert pending.bit_count() <= cap
        if j == r and pending == 0:
            return 1
        ans = 0
        bits = [i for i in range(j) if pending >> i & 1]
        if j < r and all(pi[i] > pi[j] for i in bits):
            ans += go(j + 1, pending | (1 << j))
        for i in bits:
            ans += go(j, pending ^ (1 << i))
        return ans

    return go(0, 0)


def check_common_cut(max_r=7):
    total = checks = 0
    for r in range(1, max_r + 1):
        by_h, perms = defaultdict(int), defaultdict(int)
        seen = set()
        for pi in permutations(range(r)):
            c = colors(pi)
            h = max(c)
            vc = [0] * r
            for i, a in enumerate(pi):
                vc[a] = c[i]
            key = (c, tuple(vc))
            assert key not in seen
            seen.add(key)
            count = arrangement_count(pi)
            assert count <= comb(2 * r, r) // (r + 1) * h**r
            by_h[h] += count
            perms[h] += 1
            total += 1
        assert sum(by_h.values()) == factorial(r) * comb(2 * r, r) // (r + 1)
        for h in range(1, r + 1):
            N = sum(v for a, v in by_h.items() if a <= h)
            P = sum(v for a, v in perms.items() if a <= h)
            assert P <= h**(2*r)
            assert N <= 4**r * h**(3*r)
            q = Fraction(2**r * N, factorial(2*r) * factorial(r))
            assert q <= Fraction(2**r, factorial(r) * factorial(r+1))
            assert q <= Fraction((8*h**3)**r, factorial(r)**3)
            checks += 1
        print(f'r={r} total arrangements={sum(by_h.values())} by height={dict(sorted(by_h.items()))}')
    print(f'PASS {total} distinct permutation encodings, {checks} capped exact probability comparisons')


def compositions(n, b):
    if b == 1:
        yield (n,)
    else:
        for i in range(n+1):
            for tail in compositions(n-i, b-1):
                yield (i,) + tail


def check_type_aggregation():
    # The sum after putting K local types into a designated-child group.
    cases = 0
    for r in range(0, 9):
        for K in range(1, 5):
            for H in range(1, 5):
                actual = Fraction(0)
                for rr in compositions(r, K):
                    mult = factorial(r)
                    for i in rr:
                        mult //= factorial(i)
                    w = Fraction(mult**3)
                    for i in rr:
                        w *= min(Fraction(2**i), Fraction((8*H**3)**i, factorial(i)))
                    actual += w
                assert actual <= (2*K**3)**r
                assert actual <= Fraction((8*K**4*H**3)**r, factorial(r))
                cases += 1
    print(f'PASS {cases} exact type-aggregation comparisons')


def check_balanced_cube():
    # Test the rational cubic gap underlying the 2/3-mass potential.
    cases = 0
    for n in range(1, 16):
        for m in compositions(n, 4):
            if all(8*x >= n for x in m):
                assert 4*max(m) <= 3*n
                assert 3*11**3 < 4*10**3
                cases += 1
    print(f'PASS {cases} finite balanced mass comparisons (B=4)')


if __name__ == '__main__':
    check_common_cut()
    check_type_aggregation()
    check_balanced_cube()
