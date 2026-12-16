"""Exact integer weights for the stochastic terminal-run conjecture.

Usage: python randomized-tail-weights-agent11.py m r
Pipe the output into interval-polynomial-agent11 compiled from source:
./interval m 2 3*m 2 2 40 40000 1
with 3*m replaced by its integer value. A FINAL ... 1 result is a certificate.
"""
from fractions import Fraction as F
from math import comb, lcm, gcd
import sys


def distribution(m, a, z):
    assert m >= 2 and 0 <= a and 0 <= z and a + z <= m - 1
    d = {z: F(1)}
    for i in range(1, a + 1):
        e = {}
        for y, v in d.items():
            p = F(y + 1, i * (m - 1))
            assert 0 <= p <= 1
            e[y] = e.get(y, F(0)) + v * (1 - p)
            e[y + 1] = e.get(y + 1, F(0)) + v * p
        d = e
    assert sum(d.values()) == 1
    return d


def tail(m, a, z, r):
    return sum(v for y, v in distribution(m, a, z).items() if y >= r)


def weights(m, r):
    assert 1 <= r <= m - 1
    beta = comb(2 * m, m) // 2
    star = comb(2 * m - r - 1, m - r - 1)
    w = [beta * tail(m, a, z, r) - star
         for a in range(m) for z in range(m - a)]
    D = lcm(*(x.denominator for x in w))
    v = [int(x * D) for x in w]
    g = 0
    for x in v:
        g = gcd(g, x)
    return [x // (g or 1) for x in v]


if __name__ == "__main__":
    m, r = map(int, sys.argv[1:])
    print(*weights(m, r))
