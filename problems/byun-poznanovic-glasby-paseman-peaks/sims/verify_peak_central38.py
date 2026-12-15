"""Exact replay of finite a=1 central upper-comparison cases."""
from collections import Counter
from fractions import Fraction
from math import comb


def cert(m, r):
    b = [comb(m, i) for i in range(r + 2)]
    d = [comb(r, i) for i in range(r + 1)]
    e = [comb(r + 1, i) for i in range(r + 2)]
    c = Counter(x * y for x in b[:-1] for y in e)
    c.subtract(x * y for x in b for y in d)
    c = {x: v for x, v in c.items() if v}
    assert c
    sign = 1 if c[max(c)] > 0 else -1
    p = {x: sign * v for x, v in c.items() if sign * v > 0}
    n = {x: -sign * v for x, v in c.items() if sign * v < 0}
    L = 2
    if n:
        P, N = max(p), max(n)
        C, Q = p[P], sum(n.values())
        assert P > N
        hi = 2
        while C * P**hi <= Q * N**hi:
            hi *= 2
            assert hi <= 2048
        lo = 2
        while lo < hi:
            mid = (lo + hi) // 2
            if C * P**mid > Q * N**mid:
                hi = mid
            else:
                lo = mid + 1
        L = lo
        assert C * P**L > Q * N**L
    terms = [(x, v * x * x) for x, v in c.items()]
    for ell in range(2, L):
        H = sum(w for _, w in terms)
        assert H > 0, (m, r, ell, H)
        terms = [(x, w * x) for x, w in terms]
    assert sign > 0, (m, r, sign)
    return L


def main():
    count = finite = max_cutoff = 0
    for r in range(2, 13):
        for m in range(3 * r - 3, 3 * r):
            L = cert(m, r)
            count += 1
            finite += L - 2
            max_cutoff = max(max_cutoff, L)
    t = Fraction(8,  13)
    g3 = 2 * t**3 / (1 - t**3)**2
    g4 = 2 * t**4 / (1 - t**4)**2
    assert g3 == Fraction(2249728, 2839225) and g3 < Fraction(5, 6)
    assert g4 == Fraction(233971712, 598536225) and g4 < Fraction(3, 4)
    assert Fraction(14, 23) < t
    print(f"PASS: {count} rows; {finite} finite exponent checks; "
          f"largest cutoff {max_cutoff}; g3={g3}; g4={g4}")


if __name__ == "__main__":
    main()
