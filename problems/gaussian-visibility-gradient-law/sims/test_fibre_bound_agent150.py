"""Deterministic sanity checks for Agent 5's fibre-averaged denominator lemma.

These tests do not prove the ergodic theorem or the Gaussian expectation bound.
They check the local inequalities and endpoint arithmetic used by the proof
pinned at blob f0dee985bad69f572d8ab361260dd0e6f762e455.
"""
from decimal import Decimal, getcontext
from itertools import product
import unittest

getcontext().prec = 70
Q = Decimal


class FibreBoundChecks(unittest.TestCase):
    def test_three_point_cube_has_strict_bracketing_margins(self):
        # The closed cube gives weak bounds; the open cube makes both strict.
        endpoints = (Q("-0.25"), Q("0"), Q("0.25"))
        for e0, e1, e2 in product(endpoints, repeat=3):
            left = Q(1) + e1 - e0
            right = e2 - e0 - Q(2)
            self.assertGreaterEqual(left, Q("0.5"))
            self.assertLessEqual(right, Q("-1.5"))

    def test_lipschitz_sqrt_in_transverse_parameter(self):
        # For a >= 1, c,d >= 0:
        # |sqrt(a+c)-sqrt(a+d)| = |c-d|/(sqrt(a+c)+sqrt(a+d))
        # <= |c-d|/2. Decimal arithmetic checks a broad rational grid.
        vals = [Q(i) / Q(7) for i in range(0, 50)]
        bases = [Q(1) + Q(i) / Q(5) for i in range(0, 20)]
        for a, c, d in product(bases, vals, vals):
            lhs = abs((a + c).sqrt() - (a + d).sqrt())
            rhs = abs(c - d) / Q(2)
            self.assertLessEqual(lhs, rhs + Q("1e-65"))

    def test_area_denominator_pointwise_moment_bound_inputs(self):
        # E[1 + sum_{j=0}^{n-1} Z_j^2] = n+1; Jensen/Cauchy-Schwarz
        # then gives E[sqrt(X)] <= sqrt(E[X]).
        for n in range(1, 101):
            second_moment = Q(1) + Q(n)
            self.assertEqual(second_moment, Q(n + 1))
            self.assertEqual(second_moment.sqrt(), Q(n + 1).sqrt())

    def test_terminal_safe_event_interval_is_inside_patch(self):
        # If t <= T-2 and v in (t+1,t+2), then 0 < v < T.
        for T in range(3, 80):
            for k in range(0, T + 1):
                t = Q(k) / Q(2)
                if t <= Q(T) - Q(2):
                    self.assertLess(t + Q(1), Q(T))
                    self.assertLessEqual(t + Q(2), Q(T))


if __name__ == "__main__":
    unittest.main(verbosity=2)
