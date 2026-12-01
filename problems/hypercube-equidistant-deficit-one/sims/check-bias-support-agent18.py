#!/usr/bin/env python3
"""Exact rational diagnostics for the product-bias residual support lemma.

No third-party packages. The integer margin test uses a lower Taylor sum
for exp, so no floating-point comparison is needed to certify the hypothesis.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import comb
from functools import reduce
from operator import mul


def prod(xs):
    return reduce(mul, xs, 1)


def exp_gt(x, y, terms=80):
    """Certify exp(x)>y by a partial sum with nonnegative terms."""
    term = total = F(1)
    for j in range(1, terms + 1):
        term *= x / j
        total += term
        if total > y:
            return True
    return total > y


def margin_threshold(n, m):
    for t in range(3, n + 2):
        if exp_gt(F((t - 2) ** 2, 2 * n), 2 * m):
            return t
    raise ValueError('no certified integer threshold')


def ceil(x):
    return -(-x.numerator // x.denominator)


def support_bound(rows, biases):
    n = len(biases)
    m = len(rows)
    assert n % 4 == 0 and n >= 8 and 1 <= m <= n // 2 - 1
    assert all(len(row) == n and prod(row) == 1 for row in rows)
    assert len({min(tuple(row), tuple(-b for b in row)) for row in rows}) == m
    assert all(-1 <= z <= 1 for z in biases)
    margins = [abs(sum(b * z for b, z in zip(row, biases))) for row in rows]
    margin = min(margins)
    assert margin > 2 and exp_gt((margin - 2) ** 2 / (2 * n), 2 * m)
    collision_factor = prod(1 + z * z for z in biases)
    bound = max(0, ceil(F(2 ** (n - 4), 1) / collision_factor) - m)
    return margin, collision_factor, bound


def exact_union_bound(rows, biases):
    """Use the exact one-row small-ball probability instead of Hoeffding."""
    n, m = len(biases), len(rows)
    den = prod(2 * z.denominator for z in biases)
    histograms = Counter(tuple(sorted(b * z for b, z in zip(row, biases))) for row in rows)
    bad = F(0)
    for key, times in histograms.items():
        coeffs = [1]
        for z in key:
            p, q = z.numerator, z.denominator
            nxt = [0] * (len(coeffs) + 1)
            for k, c in enumerate(coeffs):
                nxt[k] += (q + p) * c
                nxt[k + 1] += (q - p) * c
            coeffs = nxt
        assert sum(coeffs) == den
        bad += times * F(sum(coeffs[n // 2 - 1:n // 2 + 2]), den)
    if bad >= 1:
        return 0
    collision_factor = prod(1 + z * z for z in biases)
    return max(0, ceil((1 - bad) ** 2 * F(2 ** (n - 2), 1) / collision_factor) - m)


def optimized_union_bound(rows, biases):
    directions = [0 if z == 0 else (1 if z > 0 else -1) for z in biases]
    best = (0, F(0))
    for k in range(65):
        theta = F(k, 64)
        bound = exact_union_bound(rows, [theta * a for a in directions])
        best = max(best, (bound, theta))
    return best


def exact_compressed_count(rows, biases):
    """Count all strong-good sign vectors and folded even residual classes."""
    n, m = len(biases), len(rows)
    groups = Counter((tuple(row[i] for row in rows), biases[i]) for i in range(n))
    options = []
    total_den = 1
    for (column, bias), size in groups.items():
        p, q = bias.numerator, bias.denominator
        total_den *= (2 * q) ** size
        opts = []
        for k in range(size + 1):
            s = size - 2 * k
            ways = comb(size, k)
            probnum = ways * (q + p) ** (size - k) * (q - p) ** k
            opts.append((tuple(s * b for b in column), k % 2, ways, probnum))
        options.append(opts)
    good_count = good_mass_num = even_nonzero = total_count = 0
    states = 0
    for choices in product(*options):
        states += 1
        dots = tuple(map(sum, zip(*(entry[0] for entry in choices))))
        ways = prod(entry[2] for entry in choices)
        total_count += ways
        if all(abs(d) > 2 for d in dots):
            good_count += ways
            good_mass_num += prod(entry[3] for entry in choices)
        if all(d != 0 for d in dots) and sum(entry[1] for entry in choices) % 2 == 0:
            even_nonzero += ways
    assert total_count == 2 ** n
    assert even_nonzero % 2 == 0
    strong_mass = F(good_mass_num, total_den)
    assert strong_mass >= F(1, 2)
    assert even_nonzero * 2 >= good_count
    isolated_centers = sum(all(sum(a * b for a, b in zip(row, other)) != 0 for other in rows) for row in rows)
    residual = even_nonzero // 2 - isolated_centers
    margin, collision_factor, bound = support_bound(rows, biases)
    assert F(good_count, 2 ** n) * collision_factor >= strong_mass ** 2
    assert residual >= bound
    exact_bound, best_theta = optimized_union_bound(rows, biases)
    assert residual >= exact_bound
    return {'n': n, 'm': m, 'group_states': states, 'margin': str(margin),
            'certified_residual_lower_bound': bound, 'optimized_exact_union_bound': exact_bound,
            'optimized_theta': str(best_theta), 'exact_residual': residual,
            'strong_good_mass_at_least_half': True, 'isolated_centers': isolated_centers}


def heavy_example():
    n, heavy, m = 32, 24, 15
    masks = [i for i in range(1 << (n - heavy)) if i.bit_count() % 2 == 0][:m]
    rows = [tuple([1] * heavy + [(-1 if mask >> i & 1 else 1) for i in range(n - heavy)]) for mask in masks]
    t = margin_threshold(n, m)
    biases = [F(t, heavy)] * heavy + [F(0)] * (n - heavy)
    assert {0, 3, 5, 6}.issubset(masks)
    return rows, biases


def bent_example():
    h, n, m = 12, 52, 4
    rows = []
    extra = [0, 3, 5, 6]
    for a in range(m):
        row = []
        for x in range(4):
            row += [(-1 if (a & x).bit_count() % 2 else 1)] * h
        row += [(-1 if extra[a] >> i & 1 else 1) for i in range(4)]
        rows.append(tuple(row))
    t = margin_threshold(n, m)
    assert h < t <= 2 * h
    theta = F(t, 2 * h)
    biases = []
    for x in range(4):
        biases += [(-theta if x == 3 else theta)] * h
    biases += [F(0)] * 4
    return rows, biases


def bent_identity_checks():
    cases = 0
    for s in range(0, 6):
        K = 1 << s
        for a in range(K):
            for b in range(K):
                got = sum((-1 if ((u & v).bit_count() + (a & u).bit_count() + (b & v).bit_count()) % 2 else 1)
                          for u in range(K) for v in range(K))
                expected = K * (-1 if (a & b).bit_count() % 2 else 1)
                assert got == expected
                cases += 1
    return cases


def main():
    import json
    print(json.dumps({'heavy': exact_compressed_count(*heavy_example()),
                      'bent': exact_compressed_count(*bent_example()),
                      'bent_identity_cases': bent_identity_checks()}, indent=2))


if __name__ == '__main__':
    main()
