#!/usr/bin/env python3
"""Exact diagnostics for variational soft/hard block phase constructions.

No finite experiment is a premise of the asymptotic proof. All comparisons
below use integers/Fraction; explicit failures are enabled under python -O.
"""
from fractions import Fraction as Q
from itertools import product
from math import factorial


def require(ok, label):
    if not ok:
        raise RuntimeError(label)


def exp_lower(x, terms):
    return sum((x ** k / factorial(k) for k in range(terms + 1)), Q(0))


def exp_upper(x, terms):
    ratio = x / (terms + 2)
    require(Q(0) <= ratio < 1, 'positive geometric tail ratio')
    return exp_lower(x, terms) + x ** (terms + 1) / factorial(terms + 1) / (1 - ratio)


def constants():
    require(exp_lower(Q(3), 9) > 20, 'e^3 > 20')
    gamma_upper = Q(60, 19) * exp_upper(Q(3, 19), 8)
    require(gamma_upper < Q(37, 10), 'gamma < 3.7')
    require((8 * Q(37, 10) ** 2 / 3) ** 5 < 2 ** 26, 'soft A < 26/5')
    require((4 * Q(37, 10) ** 2 / 3) ** 5 < 2 ** 21, 'hard A < 21/5')
    # xi=1/1000 leaves a strict Gaussian separation margin.
    xi = Q(1, 1000)
    require((8 * Q(37, 10) ** 2 / (3 * (1 - xi))) ** 5 < 2 ** 26,
            'soft separation margin')
    require((4 * Q(37, 10) ** 2 / (3 * (1 - xi))) ** 5 < 2 ** 21,
            'hard separation margin')


def annealed():
    cases = 0
    for a, b in [(2, 2), (2, 3)]:
        edges = list(product(range(a), range(b)))
        for p in (Q(1, 3), Q(2, 5), Q(3, 4)):
            for lam in (Q(0), Q(1, 2)):
                for A in range(1 << a):
                    for B in range(1 << b):
                        k, l = A.bit_count(), B.bit_count()
                        total = Q(0)
                        for mask in range(1 << len(edges)):
                            e = mask.bit_count()
                            F = sum(bool(mask >> i & 1 and A >> u & 1 and B >> v & 1)
                                    for i, (u, v) in enumerate(edges))
                            total += p ** e * (1 - p) ** (len(edges) - e) * lam ** F
                        require(total == (1 - p * (1 - lam)) ** (k * l), 'annealed factor')
                        cases += 1
    return cases


def total_domination_polynomial(neighbors):
    n = len(neighbors)
    counts = [0] * (n + 1)
    for mask in range(1 << n):
        if all(mask & row for row in neighbors):
            counts[mask.bit_count()] += 1
    return counts


def conv(a, b):
    c = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            c[i + j] += x * y
    return c


def direct_total():
    cases = 0
    # Each A/B block has width 1 here; t=2 and two right universal anchors.
    for a, b in [(1, 1), (2, 2), (2, 3)]:
        pairs = list(product(range(a), range(b)))
        for mask in range(1, 1 << len(pairs)):
            relation = [uv for i, uv in enumerate(pairs) if mask >> i & 1]
            for pad in (0, 1, 2):
                L, R = a + b + pad, len(relation) + 2
                left_masks = [(1 << L) - 1] * 2 + [1 << u | 1 << (a + v) for u, v in relation]
                right_masks = [sum(1 << j for j, row in enumerate(left_masks) if row >> i & 1)
                               for i in range(L)]
                graph = [row << L for row in right_masks] + left_masks
                left = [0] * (L + 1)
                right = [0] * (R + 1)
                for s in range(1 << L):
                    if all(s & (1 << u | 1 << (a + v)) for u, v in relation):
                        left[s.bit_count()] += 1
                for s in range(1 << R):
                    if all(s & row for row in right_masks):
                        right[s.bit_count()] += 1
                require(total_domination_polynomial(graph) == conv(left, right), 'hard total factor')
                require(sum(right) >= 3 * 2 ** len(relation), 'anchor good mass')
                require(min(row.bit_count() for row in graph) >= 2, 'minimum degree')
                cases += 1
    return cases


def main():
    constants()
    print('PASS: exact gamma/constant/Gaussian-separation margins; '
          f'{annealed()} annealed soft/hard identities; '
          f'{direct_total()} direct total-domination polynomial identities.')


if __name__ == '__main__':
    main()
