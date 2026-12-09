#!/usr/bin/env python3
"""Exact finite algebra for the Agent62 fourth-order product-lift manuscript.

Uses Python's standard library only.  Sparse polynomials have variables
gamma, w, k and rational coefficients; kappa = w + gamma**2 - 1.
This checks algebraic identities, not the analytic equality-law proof or
the full product-Laplace transform criterion.
"""

from fractions import Fraction as F
from itertools import permutations
from math import comb


class Poly:
    """A small exact polynomial ring Q[gamma,w,k]."""

    def __init__(self, value=0):
        if isinstance(value, Poly):
            self.coeff = dict(value.coeff)
        elif isinstance(value, dict):
            self.coeff = {e: F(c) for e, c in value.items() if c}
        else:
            self.coeff = {(0, 0, 0): F(value)} if value else {}

    def __add__(self, other):
        other = Poly(other)
        out = dict(self.coeff)
        for e, c in other.coeff.items():
            out[e] = out.get(e, F(0)) + c
            if not out[e]:
                del out[e]
        return Poly(out)

    __radd__ = __add__

    def __neg__(self):
        return Poly({e: -c for e, c in self.coeff.items()})

    def __sub__(self, other):
        return self + (-Poly(other))

    def __rsub__(self, other):
        return Poly(other) - self

    def __mul__(self, other):
        other = Poly(other)
        out = {}
        for e, c in self.coeff.items():
            for f, d in other.coeff.items():
                ef = tuple(a + b for a, b in zip(e, f))
                out[ef] = out.get(ef, F(0)) + c * d
        return Poly(out)

    __rmul__ = __mul__

    def __truediv__(self, scalar):
        return self * (1 / F(scalar))

    def __pow__(self, exponent):
        assert isinstance(exponent, int) and exponent >= 0
        result = Poly(1)
        base = self
        while exponent:
            if exponent & 1:
                result *= base
            base *= base
            exponent //= 2
        return result

    def __eq__(self, other):
        return self.coeff == Poly(other).coeff

    def __repr__(self):
        return repr(self.coeff)


G = Poly({(1, 0, 0): 1})
W = Poly({(0, 1, 0): 1})
K = Poly({(0, 0, 1): 1})
KAPPA = W + G**2 - 1
U = W - 1
P = ((K - 1) * KAPPA**2 - (8*K + 4) * KAPPA + 15*K - 3
     + G**2 * (9*K + 3 - (K - 1) * KAPPA))


def check(label, actual, expected):
    assert Poly(actual) == Poly(expected), (
        f"{label}\nactual={Poly(actual)}\nexpected={Poly(expected)}"
    )


def matmul(a, b):
    assert len(a[0]) == len(b)
    return [
        [sum((a[i][q] * b[q][j] for q in range(len(b))), Poly(0))
         for j in range(len(b[0]))]
        for i in range(len(a))
    ]


def identity(n):
    return [[Poly(int(i == j)) for j in range(n)] for i in range(n)]


def determinant(a):
    n = len(a)
    total = Poly(0)
    for perm in permutations(range(n)):
        inversions = sum(perm[i] > perm[j]
                         for i in range(n) for j in range(i + 1, n))
        term = Poly((-1)**inversions)
        for i in range(n):
            term *= a[i][perm[i]]
        total += term
    return total


def leading(a, n):
    return [row[:n] for row in a[:n]]


# 1. Independent diagonal moments give all forced invariant moments.
scalar = [Poly(1), Poly(0), Poly(1), G, KAPPA]


def mx_moment(r, s):
    """E[((A+D)/2)^r ((A-D)/2)^s] from iid scalar moments."""
    assert r + s <= 4
    return sum(
        (comb(r, i) * comb(s, j) * (-1)**j
         * scalar[r+s-i-j] * scalar[i+j]
         for i in range(r + 1) for j in range(s + 1)),
        Poly(0),
    ) / 2**(r+s)


expected_mx = {
    (1, 0): 0,
    (2, 0): F(1, 2),
    (0, 2): F(1, 2),
    (3, 0): G/4,
    (1, 2): G/4,
    (4, 0): (KAPPA + 3)/8,
    (2, 2): (KAPPA - 1)/8,
    (0, 4): (KAPPA + 3)/8,
}
for key, value in expected_mx.items():
    check(f"m,x moment {key}", mx_moment(*key), value)
for r in range(5):
    for s in range(1, 5-r, 2):
        check(f"odd x moment {(r,s)}", mx_moment(r, s), 0)


# 2. Moment/localizing determinants and their exact Schur complement.
M = [
    [Poly(1), Poly(0), Poly(F(1, 2)), K/2],
    [Poly(0), Poly(F(1, 2)), G/4, K*G/4],
    [Poly(F(1, 2)), G/4, (KAPPA+3)/8, K*(KAPPA-1)/8],
    [K/2, K*G/4, K*(KAPPA-1)/8, K*(K+2)*(KAPPA+3)/24],
]
S = [
    [(U+1)/8, K*(U-3)/8],
    [K*(U-3)/8, K*((K+2)*U-2*(K-1)*G**2+6-3*K)/24],
]
for i in range(2):
    for j in range(2):
        actual = M[i+2][j+2] - M[i+2][0]*M[0][j+2] \
                 - 2*M[i+2][1]*M[1][j+2]
        check(f"Schur entry {i,j}", actual, S[i][j])
check("Schur determinant", determinant(S), -K*P/96)
check("full moment determinant", determinant(M), -K*P/192)
localizing = [[K/2, K*G/4],
              [K*G/4, K*(KAPPA-1)/8]]
check("localizing determinant", determinant(localizing), K**2*(U-1)/16)
check(
    "region identity after clearing k-1",
    P,
    (K-1)*W**2 - ((10*(K-1)+12)-(K-1)*G**2)*W + 24*K,
)


# 3. Rational coordinates for the symmetric Jacobi matrix.
# Basis norm squares are 1, 1/2, w/8.  Thus Gnorm*J is symmetric
# and J is similar to the symmetric matrix in the manuscript.
J = [
    [Poly(0), Poly(F(1, 2)), Poly(0)],
    [Poly(1), G/2, W/4],
    [Poly(0), Poly(1), G],
]
norms = [Poly(1), Poly(F(1, 2)), W/8]
power = identity(3)
m_moments = [Poly(1), Poly(0), Poly(F(1, 2)), G/4, (KAPPA+3)/8]
for n, expected in enumerate(m_moments):
    check(f"Jacobi moment {n}", power[0][0], expected)
    power = matmul(power, J)
J2 = matmul(J, J)
QJ = [[(W-4)*J2[i][j] + 2*G*J[i][j] + 2*int(i == j)
       for j in range(3)] for i in range(3)]
GQJ = [[norms[i]*QJ[i][j] for j in range(3)] for i in range(3)]
for i in range(3):
    for j in range(3):
        check(f"weighted Q(J) symmetry {i,j}", GQJ[i][j], GQJ[j][i])
for n, expected in [
    (1, W/2),
    (2, W**2*(W-2)/16),
    (3, W**3*(W-2)**2/128),
]:
    check(f"positive Q(J) weighted leading minor {n}",
          determinant(leading(GQJ, n)), expected)


# 4. Radial moments: r0 = k Q(m)/w.  Clear w denominators.
q = [Poly(2), 2*G, W-4]
eq = sum((q[j]*m_moments[j] for j in range(3)), Poly(0))
emq = sum((q[j]*m_moments[j+1] for j in range(3)), Poly(0))
em2q = sum((q[j]*m_moments[j+2] for j in range(3)), Poly(0))
eq2 = sum((q[i]*q[j]*m_moments[i+j]
           for i in range(3) for j in range(3)), Poly(0))
check("mean Q(m)", eq, W/2)
check("mean mQ(m)", emq, W*G/4)
check("mean m^2 Q(m)", em2q, W*(KAPPA-1)/8)
check("expanded Q(m)^2",
      eq2, (W-4)**2*(KAPPA+3)/8 + (W-2)*(G**2+2))
check(
    "radial correction identity times w^2",
    K**2*eq2 - W**2*K*(K+2)*(KAPPA+3)/24,
    K*P*W/12,
)

# Directly evaluate the globally nonnegative degree-four square
# (R^2 - k Q(m)/w)^2 under the formal invariant product moments.
radial_moments = [K/2, K*G/4, K*(KAPPA-1)/8]
er4 = K*(K+2)*(KAPPA+3)/24
er2q = sum((q[j]*radial_moments[j] for j in range(3)), Poly(0))
for j, expected_q in enumerate((eq, emq, em2q)):
    check(f"square residual orthogonality m^{j}",
          W*radial_moments[j] - K*expected_q, 0)
check(
    "degree-four square rejection certificate times w^2",
    W**2*er4 - 2*K*W*er2q + K**2*eq2,
    -K*P*W/12,
)


# 5. Conversely, all displayed invariant moments reproduce diagonal
# factorization through total degree four.
invariant_mx = dict(expected_mx)
invariant_mx[(0, 0)] = Poly(1)
for r in range(5):
    for s in range(5-r):
        if s % 2:
            invariant_mx[(r, s)] = Poly(0)


def ad_moment(r, s):
    return sum(
        (comb(r, i)*comb(s, j)*(-1)**j
         * invariant_mx[(r+s-i-j, i+j)]
         for i in range(r+1) for j in range(s+1)),
        Poly(0),
    )


for r in range(5):
    for s in range(5-r):
        check(f"reconstructed diagonal moment {(r,s)}",
              ad_moment(r, s), scalar[r]*scalar[s])


# 6. The explicit two-point radial multiplier has mean one and
# second moment 1+v. Use w as the formal v variable here.
v = W
check("radial multiplier mean numerator",
      (1+2*v) + 4*v/2, 1+4*v)
check("radial multiplier second moment numerator",
      (1+2*v)**2 + 4*v/4, (1+v)*(1+4*v))


# 7. Exact gamma equality pairs for all three fields.
for k in (2, 3, 5):
    gamma_squared = F(8, k-1)
    kappa = 3 + F(12, k-1)
    p = ((k-1)*kappa**2-(8*k+4)*kappa+15*k-3
         + gamma_squared*(9*k+3-(k-1)*kappa))
    assert p == 0, (k, p)


print("PASS: exact fourth-order moment and localizing identities.")
print("PASS: explicit degree-four square rejection certificate.")
print("PASS: exact feasible-region, Jacobi, and radial construction algebra.")
print("PASS: every diagonal mixed moment through total degree four.")
print("PASS: explicit radial multiplier and all-field gamma equality pairs.")
print("Scope: finite algebra only; analytic support/equality arguments are in the manuscript.")
