#!/usr/bin/env python3
"""Independent exact regression tests for the WOWII 389a repair probabilities."""
from fractions import Fraction
from itertools import combinations
from math import comb
from pathlib import Path
import sys
import unittest

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import Quartile389aDirector as source


def enumerate_success(H, s, adjacent, i, j, c):
    u, v = 0, 1
    common = list(range(2, 2 + c))
    if adjacent:
        u_only = list(range(2 + c, 2 + c + i - 1 - c))
        v_only = list(range(2 + c + i - 1 - c,
                            2 + c + i - 1 - c + j - 1 - c))
        L = i + j - c
        Nu = {v, *common, *u_only}
        Nv = {u, *common, *v_only}
    else:
        u_only = list(range(2 + c, 2 + c + i - c))
        v_only = list(range(2 + c + i - c,
                            2 + c + i - c + j - c))
        L = i + j - c + 2
        Nu = {*common, *u_only}
        Nv = {*common, *v_only}
    assert L <= H
    good = 0
    for chosen in combinations(range(H), s):
        R = set(chosen)
        if u in R or v in R:
            continue
        if len(Nu & R) != 1 or len(Nv & R) != 1:
            continue
        if not adjacent and not (set(common) - R):
            continue
        good += 1
    return Fraction(good, comb(H, s))


class RepairProbabilityTests(unittest.TestCase):
    def test_literal_pair_probabilities(self):
        for i in range(1, 5):
            for j in range(i, 5):
                for c in range(1, i + 1):
                    L = i + j - c + 2
                    H = L + 2
                    for s in range(2, H + 1):
                        den = comb(H, s)
                        prob = lambda size, r: Fraction(comb(H-size, s-r), den)
                        expected = ((i-c)*(j-c)*prob(L, 2)
                                    + (c*prob(L, 1) if c >= 2 else 0))
                        self.assertEqual(enumerate_success(H, s, False, i, j, c),
                                         expected, (i, j, c, s))
                for c in range(i):
                    L = i + j - c
                    H = L + 2
                    for s in range(2, H + 1):
                        den = comb(H, s)
                        prob = lambda size, r: Fraction(comb(H-size, s-r), den)
                        expected = ((i-1-c)*(j-1-c)*prob(L, 2)
                                    + c*prob(L, 1))
                        self.assertEqual(enumerate_success(H, s, True, i, j, c),
                                         expected, (i, j, c, s))

    def test_all_scalar_certificates_and_envelopes(self):
        source.main()
        for q, p in ((8, Fraction(7, 25)), (12, Fraction(11, 50))):
            net, baseline, saving = source.bernoulli_bound(q, p)
            self.assertLess(net, q)
            self.assertGreater(saving, 0)
        source.pair_data(4, 23,
                         lambda L, r: Fraction(7, 25)**r * Fraction(18, 25)**(L-r))
        source.pair_data(4, 39,
                         lambda L, r: Fraction(11, 50)**r * Fraction(39, 50)**(L-r))


if __name__ == "__main__":
    unittest.main()
