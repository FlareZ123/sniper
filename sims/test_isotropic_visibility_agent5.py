#!/usr/bin/env python3
"""Exact scalar regressions for isotropic Gaussian visibility constructions.

These check normalization, two-increment polynomial rank algebra, the
finite-range scaling geometry, and the blocking rectangle. They do not
replace the analytic probability proof or the explicit visible-area theorem.
"""
from fractions import Fraction as F
from math import comb


def test_radial_triangular_spectral_normalization():
    # rho(xi)=c(1-|xi|/R)_+ and S_{n-1}=area(S^{n-1}).
    # The radial integrals, after factoring powers of R and S, are exact.
    for n in range(1, 101):
        radial_second = F(1, (n + 2) * (n + 3))
        radial_mass = F(1, n * (n + 1))
        c_without_sphere = F(n * (n + 2) * (n + 3), 1)
        # c*S*R^(n+2) * radial_second / (n*S) = 1.
        gradient_variance = c_without_sphere * radial_second / n
        assert gradient_variance == 1
        # c*S*R^n*radial_mass / (S*R^2) = (n+2)(n+3)/((n+1)R^2).
        total_mass_times_R2 = c_without_sphere * radial_mass
        assert total_mass_times_R2 == F((n + 2) * (n + 3), n + 1)


def test_two_time_covariance_determinant_identity():
    # For X1=G(v)-G(0), X2=G(2v)-G(0), stationarity gives
    # Cov(X1,X2)=[[2a,b],[b,2b]], with
    # a=Var(X1)/2 and b=Var(X2)/2.
    # det = b(4a-b) = Var(X2)*Var(2X1-X2)/4.
    for a in range(1, 100):
        for b in range(1, 4 * a):
            det = (2 * a) * (2 * b) - b * b
            assert det == b * (4 * a - b)
            assert det == F((2 * b) * (2 * (4 * a - b)), 4)
            assert det > 0


def _add(a, b):
    out = [0] * max(len(a), len(b))
    for i, x in enumerate(a):
        out[i] += x
    for i, x in enumerate(b):
        out[i] += x
    return out


def _scale(c, a):
    return [c * x for x in a]


def _mul(a, b):
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i + j] += x * y
    return out


def test_second_difference_spectral_multiplier():
    # Ascending coefficients: z-1 = [-1,1], z^2-1 = [-1,0,1].
    z_minus_one = [-1, 1]
    z2_minus_one = [-1, 0, 1]
    lhs = _add(_scale(2, z_minus_one), _scale(-1, z2_minus_one))
    rhs = _scale(-1, _mul(z_minus_one, z_minus_one))
    assert lhs == rhs == [-1, 2, -1]
    # The polynomial has only z=1 as a zero, so it cannot vanish on
    # the whole interval of projected spectral support.


def test_blocking_rectangle_is_open_and_nonempty():
    # The event X1>m and X2<2m contains the unit-area open rectangle
    # (m+1,m+2) x (2m-2,2m-1), for every real m.
    for m in range(-100, 101):
        x1lo, x2hi = m + 1, 2 * m - 1
        assert x1lo > m
        assert x2hi < 2 * m
        assert (m + 2) - (m + 1) == 1
        assert (2 * m - 1) - (2 * m - 2) == 1



def test_general_two_increment_rank_polynomial():
    # For every a,b, a(z-1)+b(z^2-1)=(z-1)(a+b(z+1)).
    # The coefficient vector [-a-b,a,b] is zero only when a=b=0.
    for a in range(-20, 21):
        for b in range(-20, 21):
            lhs = [-(a + b), a, b]
            rhs = _mul([-1, 1], [a + b, b])
            assert lhs == rhs
            assert (lhs == [0, 0, 0]) == (a == 0 and b == 0)


def test_finite_range_kernel_support_geometry():
    # A compactly supported radius-one kernel at x depends only on white
    # noise in B_1(x); two such supports are disjoint when |x-y|>2.
    for d_num in range(21, 101):
        d = F(d_num, 10)
        assert d > 2
        # The nearest possible points of the two unit balls remain apart.
        assert d - F(1, 1) - F(1, 1) > 0

\nif __name__ == "__main__":
    tests = [
        test_radial_triangular_spectral_normalization,
        test_two_time_covariance_determinant_identity,
        test_second_difference_spectral_multiplier,\n        test_general_two_increment_rank_polynomial,\n        test_finite_range_kernel_support_geometry,\n        test_rescaled_dependence_range_shrinks,\n        test_explicit_one_dimensional_bump_integrals,
        test_blocking_rectangle_is_open_and_nonempty,
    ]
    for test in tests:
        test()
    print(f"PASS: {len(tests)} exact isotropic-visibility regression groups")
