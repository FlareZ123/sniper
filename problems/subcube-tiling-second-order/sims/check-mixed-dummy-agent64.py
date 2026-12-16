#!/usr/bin/env python3
"""Exact small-instance diagnostic of mixed-type dummy padding (Agent 64).

Counts original typed matchings by an independent real-vertex recurrence,
then counts padded perfect matchings using integer edge multiplicities.
Checks regularity, codegrees, and a maximum within-tile pair charge.
No asymptotic or proof-verification claim follows from these examples.
"""
from collections import Counter
from fractions import Fraction
from functools import lru_cache
from itertools import combinations
from math import comb, factorial, lcm


def cyclic(n, offsets):
    return sorted({tuple(sorted((v + a) % n for a in offsets)) for v in range(n)})


def original_count(n, types, profile):
    incident = [[[] for _ in range(n)] for _ in types]
    for i, edges in enumerate(types):
        for e in edges:
            mask = sum(1 << v for v in e)
            for v in e:
                incident[i][v].append(mask)

    @lru_cache(None)
    def visit(mask, counts):
        if not mask:
            return int(not any(counts))
        if sum(len(types[i][0]) * c for i, c in enumerate(counts)) > mask.bit_count():
            return 0
        bit = mask & -mask
        v = bit.bit_length() - 1
        ans = visit(mask ^ bit, counts)
        for i, c in enumerate(counts):
            if c:
                nxt = counts[:i] + (c - 1,) + counts[i+1:]
                for e in incident[i][v]:
                    if e & mask == e:
                        ans += visit(mask ^ e, nxt)
        return ans

    return visit((1 << n) - 1, tuple(profile))


def test(n, types, profile):
    ks = [len(e[0]) for e in types]
    deg = [len(e) * k // n for e, k in zip(types, ks)]
    for e, k, d in zip(types, ks, deg):
        assert len(set(e)) == len(e) and d > 0
        assert all(len(a) == k and len(set(a)) == k for a in e)
        assert all(sum(v in a for a in e) == d for v in range(n))
    s = n - sum(k*m for k,m in zip(ks,profile))
    assert s >= 0
    R = max(ks) + 1
    real_types = [(e, k, d, m) for e,k,d,m in zip(types,ks,deg,profile) if m]
    if s:
        real_types.append(([(v,) for v in range(n)], 1, 1, s))
    coefficients = [Fraction(k*m, n*d*comb((R-k)*m, R-k))
                    for _,k,d,m in real_types]
    Delta = lcm(*(c.denominator for c in coefficients))
    weights = [int(c*Delta) for c in coefficients]
    pools = []
    cursor = n
    edges = []
    for (real, k, d, m), a in zip(real_types, weights):
        r = R-k
        pool = tuple(range(cursor,cursor+r*m))
        pools.append(pool)
        cursor += r*m
        for e in real:
            for u in combinations(pool,r):
                edges.append((e+u,a))
    n2 = cursor
    T = sum(profile)+s
    assert n2 == R*T
    weighted_degrees = Counter()
    pairs = Counter()
    incident = [[] for _ in range(n2)]
    for e,a in edges:
        mask = sum(1 << v for v in e)
        for v in e:
            weighted_degrees[v] += a
            incident[v].append((mask,a))
        for pair in combinations(sorted(e),2):
            pairs[pair] += a
    assert all(weighted_degrees[v] == Delta for v in range(n2))
    for v,w in combinations(range(n),2):
        expected = 0
        for (real,k,d,m),a in zip(real_types,weights):
            expected += sum(v in e and w in e for e in real)*a*comb((R-k)*m,R-k)
        assert pairs[v,w] == expected
    for i, ((_,k,d,m),pool) in enumerate(zip(real_types,pools)):
        r = R-k
        for v in range(n):
            for w in pool:
                assert Fraction(pairs[v,w],Delta) == Fraction(k,n)
        for v,w in combinations(pool,2):
            assert Fraction(pairs[v,w],Delta) == Fraction(r-1,r*m-1)
        for other in pools[:i]:
            assert all(pairs[min(v,w),max(v,w)] == 0 for v in pool for w in other)
    # Independent weighted exact-cover recurrence, no count-profile constraint.
    @lru_cache(None)
    def perfect(mask):
        if not mask:
            return 1
        v = (mask & -mask).bit_length()-1
        return sum(a*perfect(mask^e) for e,a in incident[v] if e&mask == e)
    p = original_count(n, types, profile)
    factor = 1
    for (_,k,d,m),a in zip(real_types,weights):
        r = R-k
        f = factorial(r*m)//factorial(r)**m
        assert f*factorial(r)**m == factorial(r*m)
        factor *= a**m*f
    actual = perfect((1 << n2)-1)
    assert actual == p*factor, (n,profile,p,factor,actual)
    # Pair-charge bound: all dummy-dummy pairs can have relative codegree 1
    # in tiny pools, yet each pool contributes at most binom(r,2)*Delta.
    dummy_charge = sum(m*comb(R-k,2)*Fraction(R-k-1,(R-k)*m-1)
                       for _,k,_,m in real_types if R-k >= 2)
    assert dummy_charge <= sum(comb(R-k,2) for _,k,_,m in real_types)
    max_cd = max(pairs.values(),default=0)
    return p, n2, Delta, Fraction(max_cd,Delta), perfect.cache_info().currsize


def main():
    cases = [
        (6, [list(combinations(range(6),2)),cyclic(6,(0,1,2))],
         [(3,0),(1,1),(0,2),(2,0),(0,1),(1,0)]),
        (6, [cyclic(6,(0,1)),cyclic(6,(0,1)),cyclic(6,(0,2,4))],
         [(1,2,0),(1,0,1),(0,1,1),(0,0,2),(2,0,0)]),
        (6, [[(0,1),(2,3),(4,5)],[(0,1,2),(3,4,5)]],
         [(3,0),(0,2),(1,1),(2,0)]),
        (4, [list(combinations(range(4),2)),list(combinations(range(4),3))],
         [(2,0),(0,1),(1,0),(0,0)]),
        (8, [cyclic(8,(0,1)),[(0,1,2,3),(4,5,6,7)]],
         [(2,1),(0,2),(1,1),(4,0)]),
    ]
    total = 0
    for case,(n,types,profiles) in enumerate(cases,1):
        for profile in profiles:
            p,n2,D,codeg,states = test(n,types,profile)
            print(f"case={case} N={n} profile={profile} P={p} padded_N={n2} D={D} max_cd/D={codeg} states={states}")
            total += 1
    print(f"PASS {total} exact mixed-type profiles")


if __name__ == '__main__':
    main()
