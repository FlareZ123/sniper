"""Exact compact endpoint reduction for four-pair cores starting with one zero.

This verifies the new all-order families D<=8 and final one length two.
The four-element table concerns endpoint arithmetic, not graph enumeration.
"""

from fractions import Fraction
import sympy as s

D, t, T, h, hp, b, bp, ell, l2, a3, b3 = s.symbols("D t T h hp b bp ell l2 a3 b3")
Q, W = 4 * D + t, 2 * D + 1
k = (2 * D - 1) / (2 * Q)
beta = T / (2 * Q)
K = beta - (t - 2) * (2 * D - 1) / 8
eta = t * (t + 2) * T / (8 * Q**2)
ct = (t - 2) * T / (4 * Q * W)
assert s.cancel(ct - eta * (t - 2) / (t * (1 + (t - 2) * k))) == 0
n = (t - 2) * (h - hp) * ell / ((t - 2) * hp - t)
m = n / ct
da3 = -t * (n + K * m) / Q - t * (t + 2) * k * m / 4
db3 = -t * k * m
dc2 = 4 * (n + K * m) / Q
c2 = l2 + ell / b
base = a3 + h * l2 - b3 - h * c2
other = a3 + da3 + hp * (l2 + m) - b3 - db3 - hp * (c2 + dc2)
endpoint_poly = T * (hp * (t - 2 - 4 * b) - t * (b + 1)) + 2 * b * hp * W**2 * (t + 2)
assert s.cancel(other - base - (h - hp) * ell * endpoint_poly / (
    b * T * ((t - 2) * hp - t)
)) == 0

# Verify the actual coefficient identity C2-l2=ell/b, and the positive
# decomposition of T, directly from the four-pair word with a=1.
c, d, e, f, g, p = s.symbols("c d e f g p")
L = lambda q: s.Matrix([[1, 0], [2 * q, 1]])
R = lambda q: s.Matrix([[1, -2 * q * p], [0, 1]])
mat = R(h) * L(g) * R(f) * L(e) * R(d) * L(c) * R(b) * L(1)
C2 = s.expand(mat[1, 0]).coeff(p, 2) / 32
L2 = s.expand(mat[1, 1]).coeff(p, 2) / 16
assert s.expand(C2 - L2 - c * d * e * f * g) == 0
Dt, St = b + d + f + h, 1 + c + e + g
M = b * c + (b + d) * e + (b + d + f) * g
N = b**2 * c + (b + d)**2 * e + (b + d + f)**2 * g
T_actual = 8 * (St * Dt**2 - 2 * Dt * M + N) - 2 * Dt * (2 * Dt - 1)
T_actual += t * (4 * (St * Dt - M) - St + (2 * Dt - 1) * (Dt - 1))
positive_rest = sum(si * (8 * zi**2 + t * (4 * zi - 1))
                    for si, zi in ((c, d + f + h), (e, f + h), (g, h)))
assert s.expand(T_actual - (t + 2) * Dt * (2 * Dt + 1) - positive_rest) == 0

# The exact integer equation for the four endpoint lengths.
Ah, Ap = (t - 2) * h - t, (t - 2) * hp - t
den = (bp - b) * h * (hp - 1) - b * (bp + 1) * (h - hp)
assert s.expand(bp * (b + 1) * h * Ap - b * (bp + 1) * hp * Ah
                - t * den + 2 * h * hp * (bp - b)) == 0

# Complete endpoint list under D<=8, after the proved strict inequalities.
rows = []
for bv in range(1, 7):
    for bpv in range(bv + 1, 7):
        for hpv in range(bv + 2, 7):
            for hv in range(max(hpv + 1, bpv + 2), 7):
                if bv + hv > 6 or bpv + hpv > 6:
                    continue
                denv = (bpv - bv) * hv * (hpv - 1) - bv * (bpv + 1) * (hv - hpv)
                assert denv > 0
                tv = Fraction(2 * hv * hpv * (bpv - bv), denv)
                rows.append((bv, hv, bpv, hpv, tv))
assert rows == [
    (1, 4, 2, 3, Fraction(24, 5)),
    (1, 5, 2, 3, Fraction(15, 2)),
    (1, 5, 2, 4, Fraction(10, 3)),
    (1, 5, 3, 3, Fraction(5, 1)),
]
survivors = [row for row in rows if row[-1].denominator == 1 and row[-1] >= 5]
assert len(survivors) == 1
for bv, hv, bpv, hpv, tv in survivors:
    assert 8 - hv <= bpv  # the two open moment intervals are disjoint

print("FIRST_ZERO_ONE_P6_ENDPOINT_FORMULA_PASS")
print("FIRST_ZERO_ONE_POSITIVE_T_DECOMPOSITION_PASS")
print("FIRST_ZERO_ONE_INTEGER_ENDPOINT_EQUATION_PASS")
print("FIRST_ZERO_ONE_D_LE_EIGHT_ENDPOINT_TABLE_PASS", len(rows))
print("FIRST_ZERO_ONE_MOMENT_INTERVAL_EXCLUSION_PASS")
