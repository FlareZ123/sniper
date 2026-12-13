"""Exact checks of orbit-averaged parity moments; no floating-point tests."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product
from math import comb


def choose(n, k):
    return comb(n, k) if 0 <= k <= n else 0


def masks(n, d):
    return [sum(1 << i for i in S) for S in combinations(range(n), d)]


def xor_distribution(n, d, ell):
    basis = masks(n, d)
    dist = Counter({0: 1})
    for _ in range(ell):
        nxt = Counter()
        for a, ca in dist.items():
            for b in basis:
                nxt[a ^ b] += ca
        dist = nxt
    by_weight = Counter()
    for a, c in dist.items():
        by_weight[a.bit_count()] += c
    den = len(basis) ** ell
    assert sum(by_weight.values()) == den
    assert all(w % 2 == 0 for w in by_weight)
    return {w: F(c, den) for w, c in by_weight.items()}


def direct_moment(n, d, ell, p):
    q = 1 - p
    return sum(F(comb(n, c)) * p**c * q**(n-c) *
               F(sum((-1)**j * choose(d, j) * choose(n-d, c-j)
                     for j in range(d+1)), comb(n, c))**ell
               for c in range(n+1))


def evaluate(poly, s):
    return sum(a * s**w for w, a in poly.items())


def poly_product(p, q):
    out = Counter()
    for i, a in p.items():
        for j, b in q.items():
            out[i+j] += a*b
    return dict(out)


def main():
    rows = 0
    pair_rows = 0
    for n in range(1, 9):
        for d in range(n+1):
            for ell in (2, 4, 6, 8):
                poly = xor_distribution(n, d, ell)
                for p in (F(0), F(1, 17), F(1, 5), F(2, 5), F(1, 2), F(3, 5), F(16, 17), F(1)):
                    assert evaluate(poly, 1-2*p) == direct_moment(n, d, ell, p)
                    rows += 1
                if ell == 2:
                    assert poly.get(0, 0) == F(1, comb(n, d))
                    assert poly.get(2, 0) == F(d*(n-d), comb(n, d))
                    pair_rows += 1
    block_rows = 0
    cases = ((1, 0), (2, 1), (3, 1), (4, 2), (6, 3))
    for blocks in product(cases, repeat=3):
        for ell in (2, 4, 6):
            poly = {0: F(1)}
            for n, d in blocks:
                poly = poly_product(poly, xor_distribution(n, d, ell))
            for r in (0, 1, 3):
                shifted = {w+r*ell: a for w, a in poly.items()}
                for p in (F(1, 7), F(1, 2), F(6, 7)):
                    s = 1-2*p
                    direct = F(s**(r*ell))
                    for n, d in blocks:
                        direct *= direct_moment(n, d, ell, p)
                    assert evaluate(shifted, s) == direct
                    block_rows += 1
    print(f"PASS {rows} one-block exact moments, {pair_rows} low-coefficient pairs, {block_rows} three-block/noise moments")


if __name__ == '__main__':
    main()
