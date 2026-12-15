#!/usr/bin/env python3
"""Exact conductor-cover and symbolic endpoint certificate, no dependencies.

The 16 Fourier strata are indexed by four-bit coordinate masks. A support
family is a 16-bit mask of such strata. This checks every possible family
via a monotone dynamic program, then exact signed polynomial coefficients
for the finite cover basis. The analytic final exclusion uses the fooling
products and is in four-prime-exact-agent130.md.
"""
from collections import defaultdict

N = 16
ALL = (1 << N) - 1
ODD_EXCEPTION = {510, 680, 854}
EVEN_EXCEPTION = {510, 765, 854, 857, 869, 872, 916, 922, 934, 937}


def pair_cover(i, j, even):
    lo, hi = i ^ j, i | j
    if even and i & j & 1:
        hi ^= 1
    return sum(1 << x for x in range(N) if x & lo == lo and x & hi == x)


def minimal_covers(even):
    pair = [[pair_cover(i, j, even) for j in range(N)] for i in range(N)]
    cover = [0] * (ALL + 1)
    minima = []
    for mask in range(1, ALL + 1):
        bit = mask & -mask
        i, rest = bit.bit_length() - 1, mask ^ bit
        v = cover[rest] | pair[i][i]
        x = rest
        while x:
            y = x & -x
            x ^= y
            v |= pair[i][y.bit_length() - 1]
        cover[mask] = v
        if v == ALL and all(cover[mask ^ (1 << j)] != ALL
                            for j in range(N) if mask >> j & 1):
            minima.append(mask)
    # Independent monotone closure of the proposed basis: no support omitted.
    contained = [False] * (ALL + 1)
    minimal = set(minima)
    for mask in range(ALL + 1):
        contained[mask] = mask in minimal or any(
            contained[mask ^ (1 << j)] for j in range(N) if mask >> j & 1)
        assert contained[mask] == (cover[mask] == ALL)
    return minima


# Sparse polynomials in the nonnegative gap variables a,b,c.
def const(n):
    return {(0, 0, 0): n} if n else {}


def plus(*polys):
    out = defaultdict(int)
    for poly in polys:
        for exp, coef in poly.items():
            out[exp] += coef
    return {exp: coef for exp, coef in out.items() if coef}


def neg(poly):
    return {e: -c for e, c in poly.items()}


def minus(p, q):
    return plus(p, neg(q))


def times(p, q):
    out = defaultdict(int)
    for e, c in p.items():
        for f, d in q.items():
            out[tuple(x+y for x, y in zip(e, f))] += c*d
    return {exp: coef for exp, coef in out.items() if coef}


def product(*polys):
    out = const(1)
    for poly in polys:
        out = times(out, poly)
    return out


def rank_poly(mask, p, q, s, t):
    primes = (p, q, s, t)
    return plus(*(product(*(minus(v, const(1)) for j, v in enumerate(primes)
                            if i >> j & 1))
                  for i in range(N) if mask >> i & 1))


def r1(p, q, s, t):
    return plus(times(p, t), times(q, s), const(-1))


def r2(p, q, s, t):
    return plus(product(p, q, s), t, const(-1))


def nonnegative(poly):
    return all(c >= 0 for c in poly.values())


def check_coefficients(even, minima):
    a, b, c = ({(1, 0, 0): 1}, {(0, 1, 0): 1}, {(0, 0, 1): 1})
    p = const(2) if even else plus(const(3), a)
    q = plus(const(3), b) if even else plus(p, const(2), b)
    s = plus(q, const(2), c)
    lo = plus(s, const(2))
    mid_lo = plus(times(q, s), const(-2))
    mid_hi = plus(times(q, s), const(2))
    exceptions = EVEN_EXCEPTION if even else ODD_EXCEPTION
    found = set()
    count = 0
    for mask in minima:
        raw = [minus(rank_poly(mask, p, q, s, lo), r1(p, q, s, lo)),
               minus(rank_poly(mask, p, q, s, mid_lo), r1(p, q, s, mid_lo)),
               minus(rank_poly(mask, p, q, s, mid_hi), r2(p, q, s, mid_hi))]
        slope = plus(rank_poly(mask, p, q, s, const(2)),
                     neg(rank_poly(mask, p, q, s, const(1))), const(-1))
        if not all(nonnegative(x) for x in raw + [slope]):
            found.add(mask)
        d = (2 if even else 1) if mask in exceptions else 0
        assert all(nonnegative(plus(x, const(d))) for x in raw), mask
        assert nonnegative(slope), mask
        count += 4
    assert found == exceptions
    if even:
        assert all(not (i & 8 and i & 6) for m in exceptions
                   for i in range(N) if m >> i & 1)
    else:
        assert ODD_EXCEPTION == {sum(1 << i for i in range(1, 8)) + (1 << 8),
                                 sum(1 << i for i in (3, 5, 7, 9)),
                                 sum(1 << i for i in (1, 2, 4, 6, 8, 9))}
    return count


def main():
    counts = []
    tests = 0
    for even in (False, True):
        minima = minimal_covers(even)
        assert len(minima) == (474 if even else 129)
        tests += check_coefficients(even, minima)
        counts.append(len(minima))
    print(f"PASS: {2*(ALL+1)} support families, {counts[0]} odd and {counts[1]} even minimal covers, {tests} exact symbolic inequalities")


if __name__ == "__main__":
    main()
