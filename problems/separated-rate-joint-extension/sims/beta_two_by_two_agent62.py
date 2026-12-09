#!/usr/bin/env python3
"""Exact finite checks for the Agent62 all-tilt and size-two beta theorem.

Standard library only.  The manuscript proves the positive-kernel identity,
parameter-boundary limits, and completeness of the classification.
These checks cover specified symbolic identities and explicit constructions.
"""

from fractions import Fraction as F
from math import comb


class Poly:
    """Sparse exact polynomials in four formal variables."""

    def __init__(self, value=0):
        if isinstance(value, Poly):
            self.coeff = dict(value.coeff)
        elif isinstance(value, dict):
            self.coeff = {e: F(c) for e, c in value.items() if c}
        else:
            self.coeff = {(0, 0, 0, 0): F(value)} if value else {}

    def __add__(self, other):
        other = Poly(other)
        result = dict(self.coeff)
        for e, c in other.coeff.items():
            result[e] = result.get(e, F(0)) + c
            if not result[e]:
                del result[e]
        return Poly(result)

    __radd__ = __add__

    def __neg__(self):
        return Poly({e: -c for e, c in self.coeff.items()})

    def __sub__(self, other):
        return self + (-Poly(other))

    def __rsub__(self, other):
        return Poly(other) - self

    def __mul__(self, other):
        other = Poly(other)
        result = {}
        for e, c in self.coeff.items():
            for f, d in other.coeff.items():
                ef = tuple(x+y for x, y in zip(e, f))
                result[ef] = result.get(ef, F(0)) + c*d
        return Poly(result)

    __rmul__ = __mul__

    def __truediv__(self, scalar):
        return self * (1/F(scalar))

    def __pow__(self, n):
        assert isinstance(n, int) and n >= 0
        result = Poly(1)
        for _ in range(n):
            result *= self
        return result

    def __eq__(self, other):
        return self.coeff == Poly(other).coeff

    def __repr__(self):
        return repr(self.coeff)

    def derivative(self, variable):
        result = {}
        for e, c in self.coeff.items():
            if e[variable]:
                f = list(e)
                f[variable] -= 1
                result[tuple(f)] = c*e[variable]
        return Poly(result)

    def at_zero(self, variable):
        return Poly({e: c for e, c in self.coeff.items()
                     if e[variable] == 0})


V = Poly({(1, 0, 0, 0): 1})
C3 = Poly({(0, 1, 0, 0): 1})
C4 = Poly({(0, 0, 1, 0): 1})
K = Poly({(0, 0, 0, 1): 1})


def check(label, actual, expected):
    assert Poly(actual) == Poly(expected), (
        f"{label}\nactual={Poly(actual)}\nexpected={Poly(expected)}"
    )


# 1. Substitute gamma^2=c3^2/v^3, kappa=3+c4/v^2 into P,
# multiplying by v^5 to remain in a polynomial ring.
kappa_num = 3*V**2 + C4
normalized_p_times_v5 = (
    (K-1)*V*kappa_num**2 - (8*K+4)*V**3*kappa_num
    + (15*K-3)*V**5
    + C3**2*((9*K+3)*V**2-(K-1)*kappa_num)
)
differential_p = (
    (K-1)*V*C4**2 - (K-1)*C3**2*C4
    - 2*(K+5)*V**3*C4 + 6*(K+1)*V**2*C3**2 - 24*V**5
)
check("all-tilt differential polynomial",
      normalized_p_times_v5, differential_p)


# 2. Gamma shape alpha: use V as alpha and clear alpha^2.
alpha = V
gamma_p_times_alpha2 = (
    (K-1)*(3*alpha+6)**2 - (8*K+4)*alpha*(3*alpha+6)
    + (15*K-3)*alpha**2
    + 4*((9*K+3)*alpha-(K-1)*(3*alpha+6))
)
check("gamma endpoint obstruction",
      gamma_p_times_alpha2, 12*(alpha+1)*(K-1-2*alpha))


def pochhammer(x, n):
    result = F(1)
    for j in range(n):
        result *= x+j
    return result


# 3. Exact coefficient cancellation in the positive-kernel proof:
# B(a-theta+n,theta)/B(a-theta,theta)=(a-theta)_n/(a)_n.
# The remaining factor is its reciprocal.  These rational cases cover
# the real sum boundary, a nonintegral interior case, and integer fields.
for theta, a, beta in [
    (F(1, 2), F(3, 4), F(0)),
    (F(1, 2), F(5, 4), F(1, 3)),
    (F(1), F(3, 2), F(1, 2)),
    (F(2), F(5, 2), F(2)),
]:
    for n in range(8):
        beta_ratio = pochhammer(a-theta, n)/pochhammer(a, n)
        coefficient_ratio = pochhammer(a, n)/pochhammer(a-theta, n)
        assert beta_ratio*coefficient_ratio == 1
        assert pochhammer(a, n)*pochhammer(beta, n) \
               / pochhammer(a-theta, n) >= 0


# 4. Integer-field kernel inversions with their endpoint atoms.
# V is u; C3 is delta.  Integrating a monomial v^n against
# (u-v)^(theta-1) has a rational coefficient for theta=1,2.
U, DELTA = V, C3


def integrate_kernel(poly, theta):
    assert theta in (1, 2)
    result = Poly(0)
    for e, c in poly.coeff.items():
        n = e[0]
        f = list(e)
        f[0] += theta
        denominator = n+1 if theta == 1 else (n+1)*(n+2)
        result += Poly({tuple(f): c/denominator})
    return result


for a in range(1, 5):
    for b in range(1, 5):
        g = U**(a-1)*(DELTA+U)**(b-1)
        continuous = g.derivative(0)
        atom = g.at_zero(0)
        check(f"complex beta integer kernel {(a,b)}",
              atom + integrate_kernel(continuous, 1), g)
        assert all(c >= 0 for c in continuous.coeff.values())

for a in range(2, 6):
    for b in range(2, 6):
        g = U**(a-1)*(DELTA+U)**(b-1)
        continuous = g.derivative(0).derivative(0)
        atom = g.derivative(0).at_zero(0)
        check(f"quaternionic beta integer kernel {(a,b)}",
              atom*U + integrate_kernel(continuous, 2), g)
        assert all(c >= 0 for c in continuous.coeff.values())

check("complex uniform endpoint atom", Poly(1), U**0)
check("quaternionic beta(2,2) endpoint atom and continuous part",
      DELTA*U + integrate_kernel(Poly(2), 2), U*(DELTA+U))


# 5. Exact normalization and moment obligations for the explicit
# quaternionic beta(2,2) invariant probability measure.
def half_interval_power(n):
    return F(1, 2)**(n+1)/(n+1)


def midpoint_radius_moment(p, n):
    """E[m^p H^n] for manuscript formula (29), H=R^2."""
    midpoint_terms = {p: F(1)}
    for j in range(p+1):
        midpoint_terms[j] = midpoint_terms.get(j, F(0)) + (-1)**j*comb(p, j)
    radial_terms = {
        2*n+3: F(1),
        2*n+4: F(-2),
        2*n+5: F(4, 2*n+5),
    }
    return 96*sum(
        (mc*rc*half_interval_power(mp+rp)
         for mp, mc in midpoint_terms.items()
         for rp, rc in radial_terms.items()),
        F(0),
    )


assert midpoint_radius_moment(0, 0) == 1
assert 8*half_interval_power(1) == 1  # complex uniform midpoint density


def quaternionic_ad_moment(r, s):
    result = F(0)
    for i in range(r+1):
        for j in range(s+1):
            if (i+j) % 2:
                continue
            n = (i+j)//2
            sphere_moment = pochhammer(F(1, 2), n)/pochhammer(F(5, 2), n)
            result += (comb(r, i)*comb(s, j)*(-1)**j*sphere_moment
                       * midpoint_radius_moment(r+s-i-j, n))
    return result


def scalar_beta22_moment(n):
    return F(6, (n+2)*(n+3))


for r in range(5):
    for s in range(5-r):
        actual = quaternionic_ad_moment(r, s)
        expected = scalar_beta22_moment(r)*scalar_beta22_moment(s)
        assert actual == expected, (r, s, actual, expected)


# 6. The midpoint beta-integral moment obstruction at rational sums.
for alpha_sum in (F(5, 4), F(4, 3), F(3, 2), F(2)):
    # B(3/2,alpha-1)/B(1/2,alpha-1)=1/(2alpha-1).
    midpoint_variance = F(1, 4)/(2*alpha_sum-1)
    assert (midpoint_variance <= F(1, 8)) == (alpha_sum >= F(3, 2))


print("PASS: symbolic all-tilt differential and gamma endpoint identities.")
print("PASS: exact positive-kernel coefficient cancellations and integer-field inversions.")
print("PASS: endpoint atoms and exact normalization in explicit boundary examples.")
print("PASS: explicit quaternionic beta(2,2) diagonal moments through degree four.")
print("Scope: finite algebra; the manuscript proves the full construction and exact classification.")
