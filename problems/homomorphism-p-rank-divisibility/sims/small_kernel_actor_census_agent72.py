#!/usr/bin/env python3
"""Exact actor-span census for the two residual order-16 abelian kernels.

Only 64 permutations per kernel are used. No database or extension census.
Labels: F2^4 are binary words; C4 x C2^2 has low two bits in C4.
"""
from collections import Counter
from itertools import combinations, product
from functools import reduce
from operator import xor


def xor_add(a, b):
    return a ^ b


def mixed_add(a, b):
    return ((a + b) % 4) | ((a ^ b) & 12)


def mixed_neg(a):
    return ((-a) % 4) | (a & 12)


def elementary_sylow():
    pairs = list(combinations(range(4), 2))
    return [
        tuple(
            a ^ reduce(xor, (1 << i for (i, j), v in zip(pairs, bits)
                             if v and (a >> j) & 1), 0)
            for a in range(16)
        )
        for bits in product((0, 1), repeat=6)
    ]


def mixed_sylow():
    # a -> u*a+e*b+f*c; b -> 2*v*a+b; c -> 2*w*a+s*b+c.
    # This is the inverse image of UT_2(F2) on A[2]/2A.
    return [
        tuple(
            ((u*(a % 4)+2*v*((a >> 2) & 1)+2*w*((a >> 3) & 1)) % 4)
            | (((e*(a % 4)+((a >> 2) & 1)+s*((a >> 3) & 1)) % 2) << 2)
            | (((f*(a % 4)+((a >> 3) & 1)) % 2) << 3)
            for a in range(16)
        )
        for u, e, f, v, w, s in product((1, 3), (0, 1), (0, 1),
                                       (0, 1), (0, 1), (0, 1))
    ]


def extend_subgroup(mul, H, g):
    K = set(H)
    pending = [g]
    while pending:
        x = pending.pop()
        if x in K:
            continue
        for y in K:
            for z in (mul[x][y], mul[y][x]):
                if z not in K:
                    pending.append(z)
        if mul[x][x] not in K:
            pending.append(mul[x][x])
        K.add(x)
    return frozenset(K)


def all_subgroups(mul, one):
    # Every subgroup can be built by successively adjoining generators.
    base = frozenset((one,))
    seen, pending = {base}, [base]
    while pending:
        H = pending.pop()
        for g in range(len(mul)):
            if g in H:
                continue
            K = extend_subgroup(mul, H, g)
            if K not in seen:
                seen.add(K)
                pending.append(K)
    return seen


def census(name, group, add, neg):
    assert len(group) == len(set(group)) == 64
    for p in group:
        assert set(p) == set(range(16))
        assert all(p[add(a, b)] == add(p[a], p[b])
                   for a in range(16) for b in range(16))
    index = {p: i for i, p in enumerate(group)}
    one = index[tuple(range(16))]
    mul = [[index[tuple(p[a] for a in q)] for q in group] for p in group]
    orders = []
    for i in range(64):
        x, o = i, 1
        while x != one:
            x, o = mul[x][i], o+1
        orders.append(o)
    D = [[add(p[a], neg(a)) for a in range(16)] for p in group]

    def lift_size(C):
        return sum(
            all(add(D[c][a], D[c][a]) == 0 for c in C)
            and all(D[c][D[e][a]] == 0 for c in C for e in C)
            for a in range(16)
        )

    subgroups = all_subgroups(mul, one)
    active2, active3 = set(), set()
    for C in subgroups:
        if all(orders[c] <= 2 for c in C):
            ell = lift_size(C)
            assert ell in (8, 16)
            if ell == 8:
                assert len(C) in (4, 8)
                (active2 if len(C) == 4 else active3).add(C)

    active4 = {
        g for g in range(64) if orders[g] == 4
        and lift_size(extend_subgroup(mul, frozenset((one,)), g)) == 4
    }

    assert (len(active2), len(active3), len(active4)) == (4, 1, 8)
    print(name, "orders", sorted(Counter(orders).items()))
    print("active rank-two / rank-three / order-four actors:",
          len(active2), len(active3), len(active4))
    maxima = {}
    counts = Counter()
    for B in subgroups:
        n2 = sum(C <= B for C in active2)
        n3 = sum(C <= B for C in active3)
        n4 = len(active4 & B)
        bound = max(2*n2, 8*n3) + 2*n4
        assert bound < 2*len(B), (B, n2, n3, n4)
        counts[len(B)] += 1
        maxima[len(B)] = max(maxima.get(len(B), 0), bound)
    assert len(subgroups) == 225
    print("order : subgroup count, max coefficient magnitude bound")
    for n in sorted(counts):
        print(n, counts[n], maxima[n])
    assert [maxima[2**i] for i in range(7)] == [0, 0, 4, 8, 16, 24, 24]


if __name__ == "__main__":
    census("C2^4", elementary_sylow(), xor_add, lambda a: a)
    census("C4 x C2^2", mixed_sylow(), mixed_add, mixed_neg)
