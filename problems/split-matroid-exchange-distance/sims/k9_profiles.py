#!/usr/bin/env python3
"""Necessary scalar conditions for two witness families at k=9.
No matroid existence assertion or heuristic pruning is used.
"""
from collections import Counter
from itertools import combinations, permutations
from math import comb

K = 9
TYPES = [(q, w) for q in range(3, K - 1) for w in range(1, q // 2 + 1)]


def profiles():
    out = []

    def visit(start, remaining, types):
        if remaining == 0:
            m = len(types)
            Q = sum(q for q, w in types)
            d = 3 * K - Q
            S = min(comb(m, 2) - 3 * K + 2 * d,
                    (comb(m, 2) - 3 * K + 4 * d) // 2)
            if 0 <= d <= K and S >= 0 and sum(comb(q, 2) for q, w in types) <= comb(K, 2):
                out.append((tuple(types), m, Q, d, S))
            return
        for i in range(start, len(TYPES)):
            q, w = TYPES[i]
            if w <= remaining:
                visit(i, remaining - w, types + [(q, w)])

    visit(0, K, [])
    return out


def shared_choices(profile, other):
    types, m, Q, d, S = profile
    _, n, R, e, T = other
    qs = tuple(q for q, w in types)
    results = set()
    for c in range(m + 1):
        for idx in combinations(range(m), c):
            ss = tuple(qs[i] for i in idx)
            uu = tuple(qs[i] for i in range(m) if i not in idx)
            if any(4 * q - 2 * e > n for q in uu):
                continue
            if sum(4 * q - n for q in uu) > 4 * e:
                continue
            if sum(ss) > 2 * K + T:
                continue
            results.add(ss)
    return results


def compatible(a, b):
    _, m, Q, d, S = a
    _, n, R, e, T = b
    for x in shared_choices(a, b):
        for y in shared_choices(b, a):
            if len(x) != len(y):
                continue
            c = len(x)
            for yy in set(permutations(y)):
                pairs = tuple(zip(x, yy))
                if sum(max(0, 2 * (j - i)) for i, j in pairs) > S:
                    continue
                if sum(max(0, 2 * (i - j)) for i, j in pairs) > T:
                    continue
                if 12 * K - 4 * (d + e) > m * n - c + 2 * sum(min(i, j) for i, j in pairs):
                    continue
                return True
    return False


def main():
    P = profiles()
    labels = {
        ((3, 1),) * 7 + ((4, 2),): "A",
        ((3, 1),) * 5 + ((4, 2),) * 2: "B",
        ((3, 1),) * 4 + ((4, 1),) + ((4, 2),) * 2: "C",
        ((3, 1),) * 3 + ((4, 2),) * 3: "D",
    }
    pairs = set()
    for i, a in enumerate(P):
        partners = []
        for j, b in enumerate(P):
            if compatible(a, b):
                partners.append(j)
                pairs.add(labels.get(a[0], str(i)) + labels.get(b[0], str(j)))
        print(i, dict(Counter(a[0])), a[1:], "partners", partners)
    expected = {"AA", "AB", "BA", "BB", "BD", "DB", "CD", "DC", "DD"}
    assert len(P) == 13
    assert pairs == expected, pairs
    print("13 profiles; possible ordered profile pairs:", " ".join(sorted(pairs)))


if __name__ == "__main__":
    main()
