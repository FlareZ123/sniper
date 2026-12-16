"""Exact scalar certificate for the four-pair endpoint rigidity lemma.

Run with Python 3 and SymPy.  This verifies the displayed polynomial
identities and uniqueness of their linear solution.  It does not formalize
the graph-to-transfer reduction or the positivity argument in the note.
"""

import sympy as s

S, D, M, N, t, p = s.symbols("S D M N t p")
a2, a3, b3, c1, c2, l2, l3, u, v, w = s.symbols(
    "a2 a3 b3 c1 c2 l2 l3 u v w"
)
m, n = s.symbols("m n")
A1, B2 = S * D - M, D * M - N
Q = 4 * D + t
h0 = 2 * D - 1
k = h0 / (2 * Q)
J = S * D - 2 * M + (4 * N + S * t * h0 / 2) / Q
K = J - t * (t + 2) * k / 4
T = 8 * (S * D**2 - 2 * D * M + N) - 2 * D * h0 + t * (
    4 * (S * D - M) - S + h0 * (D - 1)
)
beta = T / (2 * Q)
eta = t * (t + 2) * T / (8 * Q**2)

A = 1 - 4 * A1 * p + 16 * a2 * p**2 - 64 * a3 * p**3 + 256 * u * p**4
B = -2 * D * p + 8 * B2 * p**2 - 32 * b3 * p**3 + 128 * v * p**4
C = 2 * S - 8 * c1 * p + 32 * c2 * p**2 - 128 * w * p**3
E = 1 - 4 * M * p + 16 * l2 * p**2 - 64 * l3 * p**3

F = A - (1 + t / 2) * B - t * p * C / 2
G = (1 - t / 2) * A - t * E / 2 + B / p - t * p * C
det = A * E - B * C

variables = (a2, a3, b3, c1, c2, u, v, w)
deltas = s.symbols("da2 da3 db3 dc1 dc2 du dv dw")
change = {x: x + dx for x, dx in zip(variables, deltas)}
change.update({l2: l2 + m, l3: l3 + n})


def diff(expr):
    return s.Poly(s.expand(expr.subs(change, simultaneous=True) - expr), p)


df, dg, dd = map(diff, (F, G, det))
equations = [df.nth(j) for j in (2, 3, 4)] + [dg.nth(j) for j in (2, 3, 4)]
equations += [dd.nth(j) for j in (2, 3)]
matrix, vector = s.linear_eq_to_matrix(equations, deltas)
linear_determinant = s.factor(matrix.det())
assert s.expand(linear_determinant - 2**41 * t * Q**2 * (t + 2)) == 0
claimed = (
    -t * m / Q,
    -t * (n + K * m) / Q - t * (t + 2) * k * m / 4,
    -t * k * m,
    4 * m / Q,
    4 * (n + K * m) / Q,
    eta * m - t * k * n,
    eta * m - t * k * n,
    (t - 2) * (eta * m - t * k * n) / t,
)
sol = dict(zip(deltas, claimed))
for eq in equations:
    assert s.cancel(eq.subs(sol, simultaneous=True)) == 0
assert s.cancel(beta - J - k * ((D - 1) * t - 2 * D)) == 0

# Check the positive expression by substituting the actual four zero-neighbor
# levels; the mathematical sign proof is in the companion note.
a, b, c, d, e, f, g, h = s.symbols("a b c d e f g h")
actual = {
    S: a + c + e + g,
    D: b + d + f + h,
    M: b * c + (b + d) * e + (b + d + f) * g,
    N: b**2 * c + (b + d) ** 2 * e + (b + d + f) ** 2 * g,
}
degrees = (b + d + f + h, d + f + h, f + h, h)
masses = (a, c, e, g)
T_positive = 8 * sum(si * ci**2 for si, ci in zip(masses, degrees))
T_positive -= 2 * (b + d + f + h) * (2 * (b + d + f + h) - 1)
T_positive += t * (
    sum(si * (4 * ci - 1) for si, ci in zip(masses, degrees))
    + (2 * (b + d + f + h) - 1) * (b + d + f + h - 1)
)
assert s.expand(T.subs(actual, simultaneous=True) - T_positive) == 0

# The full coefficient parametrization really comes from a four-pair word.
L = lambda z: s.Matrix([[1, 0], [2 * z, 1]])
R = lambda z: s.Matrix([[1, -2 * z * p], [0, 1]])
transfer = R(h) * L(g) * R(f) * L(e) * R(d) * L(c) * R(b) * L(a)
assert s.expand(transfer.det() - 1) == 0
assert s.expand(transfer[0, 0]).coeff(p, 4) == 256 * a * b * c * d * e * f * g * h
assert s.expand(transfer[0, 1]).coeff(p, 4) == 128 * b * c * d * e * f * g * h
assert s.expand(transfer[1, 0]).coeff(p, 3) == -128 * a * b * c * d * e * f * g
assert s.expand(transfer[1, 1]).coeff(p, 3) == -64 * b * c * d * e * f * g
assert s.expand(transfer[1, 1]).coeff(p, 2) == 16 * (
    b * c * d * e + b * c * d * g + b * c * f * g + b * e * f * g + d * e * f * g
)
assert s.expand(transfer[0, 0]).coeff(p, 1) == -4 * A1.subs(actual, simultaneous=True).expand()
assert s.expand(transfer[0, 1]).coeff(p, 1) == -2 * actual[D]
assert s.expand(transfer[0, 1]).coeff(p, 2) == 8 * B2.subs(actual, simultaneous=True).expand()
assert s.expand(transfer[1, 0]).coeff(p, 0) == 2 * actual[S]
assert s.expand(s.expand(transfer[1, 1]).coeff(p, 1) + 4 * actual[M]) == 0

# An additional exact necessary parabola, preserved as a research reduction.
alpha = (1 - S - D + 2 * D / t) * eta
alpha += M * (-t * K / Q - t * (t + 2) * k / 4) - B2 * 4 * K / Q
alpha += a2 - t * l2 / Q - 4 * b3 / Q + t * k * c1
gamma = t * (t + 2) / Q**2
assert s.cancel(dd.nth(4).subs(sol, simultaneous=True) / 256 - (
    beta * n + alpha * m - gamma * m**2
)) == 0

# Finite polynomial certificates for first zero run one and t=1,2,3,4.
# No graph bound is used: each check is positivity on an entire orthant.
actual_coefficients = dict(actual)
actual_coefficients.update({
    a2: s.expand(transfer[0, 0]).coeff(p, 2) / 16,
    b3: -s.expand(transfer[0, 1]).coeff(p, 3) / 32,
    c1: -s.expand(transfer[1, 0]).coeff(p, 1) / 8,
    l2: s.expand(transfer[1, 1]).coeff(p, 2) / 16,
})
ct = (t - 2) * beta / (2 * (2 * D + 1))
assert s.cancel(ct - eta * (t - 2) / (t * (1 + (t - 2) * k))) == 0
rho_num, rho_den = s.cancel(alpha + beta * ct).as_numer_denom()
assert s.expand(rho_den - 4 * (2 * D + 1) * Q) == 0
rho_run_num = -s.expand(rho_num.subs(actual_coefficients, simultaneous=True).subs(a, 1))
run_variables = (b, c, d, e, f, g, h)
for fixed_t in (1, 2, 3, 4):
    positive = s.Poly(rho_run_num.subs(t, fixed_t), *run_variables).shift_list([1] * 7)
    assert len(positive.terms()) == 346
    assert all(value > 0 for value in positive.coeffs())
    assert positive.TC() > 0
    print("FIRST_ZERO_ONE_CERTIFICATE", fixed_t, "terms", len(positive.terms()),
          "constant", positive.TC(), "minimum", min(positive.coeffs()))

# A universal order constraint at t>=2, useful beyond the proved families:
# alpha is strictly negative.  Shift all eight positive run lengths by one,
# and shift t by two; this is a single exact polynomial certificate.
alpha_num, alpha_den = s.cancel(alpha).as_numer_denom()
assert s.expand(alpha_den - 8 * Q**2) == 0
alpha_run_num = -s.expand(alpha_num.subs(actual_coefficients, simultaneous=True))
positive_alpha = s.Poly(alpha_run_num, a, b, c, d, e, f, g, h, t).shift_list([1] * 8 + [2])
assert len(positive_alpha.terms()) == 1203
assert all(value > 0 for value in positive_alpha.coeffs())
assert positive_alpha.TC() > 0
print("ALPHA_NEGATIVE_T_GE_TWO", "terms", len(positive_alpha.terms()),
      "constant", positive_alpha.TC(), "minimum", min(positive_alpha.coeffs()))

# Fixed one-run vector: the first three moments leave one rational parameter.
z = s.symbols("z")
zero_change = {
    a: a - d * f * (d + f) * z,
    c: c + f * (b + d) * (b + d + f) * z,
    e: e - b * (b + d + f) * (d + f) * z,
    g: g + b * d * (b + d) * z,
}
for moment in (actual[S], actual[M], actual[N]):
    assert s.expand(moment.subs(zero_change, simultaneous=True) - moment) == 0
aa, bb, cc, ee = transfer[0, 0], transfer[0, 1], transfer[1, 0], transfer[1, 1]
fixed_F = s.expand(aa - (1 + t / 2) * bb - t * p * cc / 2).coeff(p, 2)
fixed_G = s.expand((1 - t / 2) * aa - t * ee / 2 + bb / p - t * p * cc).coeff(p, 2)
uf = s.Poly(s.expand((fixed_F.subs(zero_change, simultaneous=True) - fixed_F) / z), z)
vg = s.Poly(s.expand((fixed_G.subs(zero_change, simultaneous=True) - fixed_G) / z), z)
assert uf.degree() == vg.degree() == 1
positive_factor = 4 * (b + d + f) * (d + f) * (2 * f + 4 * h + t)
positive_factor += (b + 2 * d + f) * (8 * h**2 + (4 * h - 1) * t)
positive_resultant = 64 * b**2 * d**2 * f**2 * (b + d) * (d + f) * (b + d + f)
positive_resultant *= (b * c * (d + f) + e * f * (b + d)) * positive_factor
assert s.expand(uf.nth(1) * vg.nth(0) - vg.nth(1) * uf.nth(0) - positive_resultant) == 0
print("FIXED_ONE_RUN_VECTOR_POSITIVE_CERTIFICATE_PASS")

# The remaining t=1, D=5 cross-final comparisons.  The endpoint equations
# force first lengths (a,a')=(3,2) or (9,3), with final lengths (1,2).
alpha1_num, _ = s.cancel(alpha.subs(t, 1)).as_numer_denom()
rho1_num, _ = s.cancel((alpha + beta * eta / (k + 3)).subs(t, 1)).as_numer_denom()
alpha1_num = -s.expand(alpha1_num.subs(actual_coefficients, simultaneous=True))
rho1_num = -s.expand(rho1_num.subs(actual_coefficients, simultaneous=True))
for one_pattern in ((2, 1, 1), (1, 2, 1), (1, 1, 2)):
    row = {a: 3, b: one_pattern[0], d: one_pattern[1], f: one_pattern[2], h: 1}
    pp = s.Poly(alpha1_num.subs(row), c, e, g).shift_list([1, 1, 1])
    assert len(pp.terms()) == 10 and all(value > 0 for value in pp.coeffs())
    assert pp.TC() > 0
    print("D_FIVE_T_ONE_A_THREE", one_pattern, "constant", pp.TC(), "minimum", min(pp.coeffs()))

competitor_zeros = {
    (2, 1, 1): (g + 18, c - 3 * g - 18, e + 3 * g + 6),
    (1, 2, 1): (c + g + 18, -3 * g - 18, e + 3 * g + 6),
    (1, 1, 2): (c + g + 18, e - 3 * g - 18, 3 * g + 6),
}
for one_pattern, (cp, ep, gp) in competitor_zeros.items():
    row = {a: 9, b: one_pattern[0], d: one_pattern[1], f: one_pattern[2], h: 1}
    original = [s.expand(moment.subs(row)) for moment in (actual[S], actual[M], actual[N])]
    competing = (3 + cp + ep + gp, cp + 2 * ep + 3 * gp, cp + 4 * ep + 9 * gp)
    assert all(s.expand(left - right) == 0 for left, right in zip(original, competing))
    if one_pattern == (1, 2, 1):
        assert ep == -3 * g - 18
        continue
    shifts = [22, 1, 1] if one_pattern == (2, 1, 1) else [1, 22, 1]
    pp = s.Poly(rho1_num.subs(row), c, e, g).shift_list(shifts)
    assert len(pp.terms()) == 10 and all(value > 0 for value in pp.coeffs())
    assert pp.TC() > 0
    print("D_FIVE_T_ONE_A_NINE", one_pattern, "constant", pp.TC(), "minimum", min(pp.coeffs()))
print("FOUR_PAIR_LINEAR_SYSTEM_PASS")
print("LINEAR_DETERMINANT", linear_determinant)
print("ETA_POSITIVE_EXPRESSION_PASS")
print("FOUR_PAIR_TRANSFER_PARAMETRIZATION_PASS")
print("FOUR_PAIR_PARABOLA_IDENTITY_PASS")
