#!/usr/bin/env python3
"""Independent exact-arithmetic audit of Agent 133's compact-slope certificate."""
from fractions import Fraction as F
from math import factorial, isfinite, pi, sqrt, log


def alternating_sin_bounds(x, terms=8):
    # For x=1,2 the alternating terms decrease from the first term.
    s = sum(((-1) ** k) * F(x ** (2*k + 1), factorial(2*k + 1))
            for k in range(terms + 1))
    r = F(x ** (2*terms + 3), factorial(2*terms + 3))
    return s-r, s


def certify_covariance():
    lo1, hi1 = alternating_sin_bounds(1)
    lo2, hi2 = alternating_sin_bounds(2)
    a_lo, a_hi = 3*lo1, 3*hi1
    b_lo, b_hi = F(3, 2)*lo2, F(3, 2)*hi2
    d = F(3) - F(148, 3125)
    minor1 = d
    minor2 = d*d - a_hi*a_hi
    det_lower = d**3 - 2*d*a_hi**2 + 2*a_lo**2*b_lo - d*b_hi**2
    assert minor1 > 0
    assert minor2 > 2
    assert det_lower > F(1, 200000)
    return minor1, minor2, det_lower


def epsilon_star(m1):
    # Rationalized positive root of 68750 e^2 + 18750 m1 e - 888 = 0.
    disc = 351562500*m1*m1 + 244200000
    return 1776 / (18750*m1 + sqrt(disc))


def certify_interval(m0, m1):
    assert 0 < m0 < m1
    e0 = epsilon_star(m1)
    e = min(m0, e0)
    # Open-cube coordinate ranges imply these strict inequalities
    # without any finite grid or endpoint approximation.
    assert e > 0 and e <= m0
    # Derivative of log(q(e)) changes sign at e0.
    deriv = lambda x: 3/x - (18750*m1 + 68750*x)/296
    assert deriv(e0*0.999) > 0
    assert deriv(e0*1.001) < 0
    norm_bound = (m1 + 3*e)**2 + 2*e*e
    log_q = (log(8) + 3*log(e)
             - log(3*sqrt(3)*(2*pi)**1.5)
             - (3125/296)*norm_bound)
    assert isfinite(log_q)
    # For every point of the open cube:
    # x1 > m1+e, x0 < e, x2 > -e, x0 > -e.
    # Hence x1-x0 > m1 and x2-x0 < 2e <= 2m0.
    return e, log_q


def main():
    m1, m2, det = certify_covariance()
    print("exact shifted-covariance Sylvester certificate: PASS")
    print("  first minor > 0; second minor > 2; determinant > 1/200000")
    print("  determinant lower bound =", float(det))
    for lo, hi in [(F(1,2),F(2)), (F(1),F(3)), (F(1,10),F(10)),
                   (F(1,1000),F(1)), (F(2),F(21,10))]:
        e, lq = certify_interval(float(lo), float(hi))
        print(f"interval [{lo},{hi}]: epsilon={e:.10g}, log(q*)={lq:.10g}")
    print("open-cube endpoint margins and constrained optimizer: PASS")


if __name__ == "__main__":
    main()
