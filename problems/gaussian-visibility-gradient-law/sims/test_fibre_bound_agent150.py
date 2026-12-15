"""Deterministic sanity checks for Agent 5's fibre-averaged denominator lemma.

These tests do not prove the ergodic theorem or the Gaussian expectation bound.
They check the local inequalities and endpoint arithmetic used by the proof
pinned at blob f0dee985bad69f572d8ab361260dd0e6f762e455.
"""
from decimal import Decimal, getcontext
from itertools import product

getcontext().prec = 70
Q = Decimal


def test_three_point_cube_has_strict_bracketing_margins():
    # Coordinates are deviations from (0, 2, 0), each in [-1/4, 1/4].
    # F(t+1)-F(t) = (g1-g0)-1 > 1/2.
    # F(t+2)-F(t) = (g2-g0)-2 < -3/2.
    endpoints = (Q("-0.25"), Q("0"), Q("0.25"))
    for e0, e1, e2 in product(endpoints, repeat=3):
        left = Q(1) + e1 - e0
        right = e2 - e0 - Q(2)
        assert left > Q("0.5")
        assert right < Q("-1.5")


def test_lipschitz_sqrt_in_transverse_parameter():
    # For a >= 1, c,d >= 0:
    # |sqrt(a+c)-sqrt(a+d)| = |c-d|/(sqrt(a+c)+sqrt(a+d))
    # <= |c-d|/2. Decimal arithmetic checks a broad rational grid.
    vals = [Q(i) / Q(7) for i in range(0, 50)]
    bases = [Q(1) + Q(i) / Q(5) for i in range(0, 20)]
    for a, c, d in product(bases, vals, vals):
        lhs = abs((a + c).sqrt() - (a + d).sqrt())
        rhs = abs(c - d) / Q(2)
        assert lhs <= rhs + Q("1e-65")


def test_area_denominator_pointwise_moment_bound_inputs():
    # The proof uses E[1 + sum_{j=0}^{n-1} Z_j^2] = n+1 and
    # Cauchy-Schwarz: E[sqrt(X)] <= sqrt(E[X]).
    # Check the deterministic dimension/count identity for all n in a range.
    for n in range(1, 101):
        second_moment = Q(1) + Q(n)
        assert second_moment == Q(n + 1)
        assert second_moment.sqrt() == Q(n + 1).sqrt()


def test_terminal_safe_event_interval_is_inside_patch():
    # If t <= T-2 and v in (t+1,t+2), then 0 < v < T.
    # Exhaust rational boundary representatives, including t=T-2.
    for T in range(3, 80):
        for k in range(0, T + 1):
            t = Q(k, 2)
            if t <= Q(T) - Q(2):
                v_lo, v_hi = t + Q(1), t + Q(2)
                assert v_lo > t
                assert v_hi <= Q(T)
                # The IVT witness is strictly below v_hi, hence inside [0,T].
                assert v_hi <= Q(T)


if __name__ == "__main__":
    import unittest
    unittest.main()
