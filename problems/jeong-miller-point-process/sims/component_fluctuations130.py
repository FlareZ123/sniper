#!/usr/bin/env python3
"""Exact small-site tests of the new component fluctuation proof.
The labels stay distinct even for equal grounds. No asymptotic inference.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations, permutations
from random import Random


def union(grounds, labels):
    g = 0
    for i in labels:
        g |= grounds[i]
    return g


def components(grounds, labels):
    todo = set(labels)
    out = []
    while todo:
        comp = {todo.pop()}
        g = union(grounds, comp)
        while True:
            new = {i for i in todo if g & grounds[i]}
            if not new:
                break
            todo -= new
            comp |= new
            g |= union(grounds, new)
        out.append(frozenset(comp))
    return out


def connected(grounds, labels):
    return len(components(grounds, labels)) == 1


def power(p, mask):
    return p ** mask.bit_count()


def check_family(grounds, n, h, p=Fraction(1, 3)):
    assert all(g.bit_count() == h and g < 1 << n for g in grounds)
    m = len(grounds)
    if not m:
        return 0
    sites = range(1 << n)
    active = [tuple(i for i, g in enumerate(grounds) if g & mask == g)
              for mask in sites]
    comps = [components(grounds, ids) for ids in active]
    weights = [power(p, mask) * (1 - p) ** (n - mask.bit_count())
               for mask in sites]
    assert sum(weights) == 1
    tests = 0
    for t in range(1, min(3, m) + 1):
        loose, nonlinear, extensions = [], [], []
        for c in combinations(range(m), t):
            if connected(grounds, c):
                g = union(grounds, c)
                (loose if g.bit_count() == t * (h - 1) + 1 else nonlinear).append((c, g))
        for c in combinations(range(m), t + 1):
            if connected(grounds, c):
                extensions.append((c, union(grounds, c)))
        ext_count = Counter(g for _, g in extensions)
        H, Z, D, V = [], [], [], []
        for mask, act, cs in zip(sites, active, comps):
            aset = set(act)
            trees = [(c, g) for c, g in loose if g & mask == g]
            z = len(trees)
            hhat = sum(len(c) == t and union(grounds, c).bit_count() == t * (h - 1) + 1 for c in cs)
            ht = sum(len(c) == t for c in cs)
            v = sum(g & mask == g for _, g in nonlinear)
            bad = sum(any(grounds[e] & g for e in aset.difference(c)) for c, g in trees)
            assert z - hhat == bad and 0 <= ht - hhat <= v
            assert bad <= (t + 1) * sum(g & mask == g for _, g in extensions)
            H.append(ht)
            Z.append(z)
            D.append(bad)
            V.append(v)
            tests += 2
        ez = sum(w * z for w, z in zip(weights, Z))
        ed = sum(w * d for w, d in zip(weights, D))
        ed2 = sum(w * d * d for w, d in zip(weights, D))
        assert ez == sum(power(p, g) for _, g in loose)
        assert ed <= (t + 1) * sum(power(p, g) for _, g in extensions)
        es = Fraction(0)
        forced = Fraction(0)
        for x in range(n):
            bit = 1 << x
            for mask in sites:
                if mask & bit:
                    continue
                hi = mask | bit
                delta = D[hi] - D[mask]
                wx = sum(c for g, c in ext_count.items() if g & bit and g & hi == g)
                assert 0 <= delta <= (t + 1) * wx
                # The low-site-state weight divided by (1-p) is the
                # product law on all remaining sites.
                w = weights[mask] / (1 - p)
                es += p * (1 - p) * w * delta * delta
                forced += p * w * wx * wx
                tests += 1
        pairs = sum(c * d * (g & j).bit_count() * power(p, g | j)
                    for g, c in ext_count.items() for j, d in ext_count.items())
        assert forced == pairs
        assert ed2 - ed * ed <= es <= (t + 1) ** 2 * (1 - p) * pairs
        # Occurrence second moment, including pairs with identical grounds.
        z2 = sum(w * z * z for w, z in zip(weights, Z))
        assert z2 == sum(power(p, g | j) for _, g in loose for _, j in loose)
        tests += 5
    return tests


def actual_families(coeffs, n):
    """Injective rows modulo equal coefficients, and sign at balanced zero."""
    balanced = sorted(coeffs) == sorted(-u for u in coeffs)
    by_target = defaultdict(set)
    for sites in permutations(range(n), len(coeffs)):
        b = sum(u * x for u, x in zip(coeffs, sites))
        row = tuple(sorted(zip(sites, coeffs)))
        if balanced and b == 0:
            row = min(row, tuple((x, -u) for x, u in row))
        by_target[b].add(row)
    for rows in by_target.values():
        # Do not deduplicate grounds: only the coefficient rows are quotiented.
        yield [sum(1 << x for x, _ in row) for row in sorted(rows)]


def main():
    rng = Random(130)
    families = 0
    checks = 0
    for h, n in [(2, 4), (3, 5)]:
        grounds = [sum(1 << x for x in c) for c in combinations(range(n), h)]
        for mask in range(1 << len(grounds)):
            selected = [g for i, g in enumerate(grounds) if mask >> i & 1]
            if h == 3 and mask.bit_count() > 5:
                continue
            checks += check_family(selected, n, h)
            families += 1
    for h, n in [(2, 5), (3, 6), (4, 6)]:
        grounds = [sum(1 << x for x in c) for c in combinations(range(n), h)]
        for _ in range(70):
            selected = [rng.choice(grounds) for _ in range(rng.randint(1, 8))]
            checks += check_family(selected, n, h, Fraction(2, 5))
            families += 1
    actual = 0
    for coeffs, n in [((1, 1), 7), ((1, -1), 7), ((1, 2), 7),
                      ((1, 1, 1), 6), ((1, -1, 2), 6), ((2, 3, -4), 6),
                      ((1, 2, 3), 6), ((1, 1, -1, -1), 6)]:
        for gs in actual_families(coeffs, n):
            if len(gs) > 10:
                continue  # explicit bounded diagnostic, not enumeration theorem
            checks += check_family(gs, n, len(coeffs))
            actual += 1
    print(f"PASS: {families} abstract labelled families, {actual} actual expression-orbit families, {checks} exact checks")


if __name__ == '__main__':
    main()
