#!/usr/bin/env python3
"""Exact breakpoint audit of the all-real active-star core inequalities.

For fixed a in {0,...,4} and z in {0,1}, the normalized core cut is
piecewise affine in u=b/m. Its only breakpoints are intersections of the
three affine candidates defining E, the interval endpoints, and T=15/2.
Checking these exact rational endpoints proves the inequalities on [0,6].
"""
from fractions import Fraction as F
from math import comb


def core(a: int, z: int, u: F):
    C = F(comb(a, 2))
    E = min(F(3 * a), 2 * u, u + C)
    T = 2 * a + u + z
    d = 3 * a + 3 * u + 6 * z - 2 * E - 2 * z * u
    return T, d


def breakpoints(a: int, z: int):
    C = F(comb(a, 2))
    candidates = {
        F(0), F(6),
        F(3 * a, 2), C, F(3 * a) - C,
        F(15, 2) - 2 * a - z,
    }
    return sorted(x for x in candidates if 0 <= x <= 6)


def main():
    expansion_minima = []
    hub_minima = []
    for a in range(5):
        xs = breakpoints(a, 0)
        expansion = [
            core(a, 0, u)[1] - min(core(a, 0, u)[0], 15 - core(a, 0, u)[0])
            for u in xs
        ]
        lo = min(expansion)
        assert lo >= 0, (a, xs, expansion)
        expansion_minima.append(lo)

        ys = breakpoints(a, 1)
        hub = []
        for u in ys:
            T, d = core(a, 1, u)
            hub.append(d + max(T - F(15, 2), F(0)) - 6)
        hi = min(hub)
        assert hi >= 0, (a, ys, hub)
        hub_minima.append(hi)
    assert expansion_minima == [F(0), F(1), F(0), F(0), F(5)]
    assert hub_minima == [F(0), F(0), F(3, 2), F(5, 2), F(3, 2)]
    print("PASS active-star exact breakpoints")
    print("expansion minima z=0:", expansion_minima)
    print("hub minima z=1:", hub_minima)


if __name__ == "__main__":
    main()
