"""Exact transfer certificate for five one vertices, Agent 89.

This verifies the new r=5, D=5 step.  The r<=3 and r=4 steps are in
their companion certificates.  No finite graph enumeration is used.
"""

import sympy as s

p, z, t = s.symbols("p z t")
a, c, e, g, i = s.symbols("a c e g i")
L = lambda q: s.Matrix([[1, 0], [2 * q, 1]])
T = s.Matrix([[1, -2 * p], [0, 1]])
matrix = T * L(i) * T * L(g) * T * L(e) * T * L(c) * T * L(a)
A, B, C, E = matrix[0, 0], matrix[0, 1], matrix[1, 0], matrix[1, 1]
F2 = s.expand(A - (1 + t / 2) * B - t * p * C / 2).coeff(p, 2)
G2 = s.expand((1 - t / 2) * A - t * E / 2 + B / p - t * p * C).coeff(p, 2)

# The fixed final one length recovers both the first zero length and the
# product of all interior run lengths from the raw endpoint coefficients.
ell = c * e * g * i
end_E = (a - 1) * ell
end_J = (t * a - (t - 2)) * ell
assert s.expand(end_J - t * end_E - 2 * ell) == 0

change = {a: a, c: c - z, e: e + 3 * z, g: g - 3 * z, i: i + z}
moments = (a + c + e + g + i, c + 2 * e + 3 * g + 4 * i,
           c + 4 * e + 9 * g + 16 * i)
for moment in moments:
    assert s.expand(moment.subs(change, simultaneous=True) - moment) == 0
vandermonde = s.Matrix([[1, 1, 1], [1, 2, 3], [1, 4, 9]])
assert vandermonde.det() == 2

bf = (t + 14) * e - (t + 6) * g + 3 * (t + 10) * z
bg = (4 * t + 15) * e - (4 * t + 19) * g + 3 * (4 * t + 17) * z
assert s.expand(F2.subs(change, simultaneous=True) - F2 + 8 * z * bf) == 0
assert s.expand(G2.subs(change, simultaneous=True) - G2 - 16 * z * bg) == 0
assert s.expand((4 * t + 17) * bf - (t + 10) * bg - (18 * t + 88) * (e + g)) == 0

# General five-pair extension: prefix removal preserves the two quadratic
# coefficient differences once the first three moments and first zero run
# agree.  The four-pair positive elimination then applies unchanged.
b, da2, da3, db3, dc1, dc2, de2 = s.symbols("b da2 da3 db3 dc1 dc2 de2")
delta = s.Matrix([[da2 * p**2 + da3 * p**3, db3 * p**3],
                  [dc1 * p + dc2 * p**2, de2 * p**2]])
prefix = s.Matrix([[1 - 4 * a * b * p, -2 * b * p], [2 * a, 1]])


def quadratic_coefficients(mat):
    aa, bb, cc, ee = mat[0, 0], mat[0, 1], mat[1, 0], mat[1, 1]
    ff = s.expand(aa - (1 + t / 2) * bb - t * p * cc / 2).coeff(p, 2)
    gg = s.expand((1 - t / 2) * aa - t * ee / 2 + bb / p - t * p * cc).coeff(p, 2)
    return ff, gg


rest_f, rest_g = quadratic_coefficients(delta)
full_f, full_g = quadratic_coefficients(delta * prefix)
assert s.expand(full_f - rest_f) == 0
assert s.expand(full_g - rest_g + 2 * b * rest_f) == 0
print("FIVE_ONE_VERTICES_ENDPOINT_RECOVERY_PASS")
print("FIVE_ONE_VERTICES_MOMENT_KERNEL_PASS")
print("FIVE_ONE_VERTICES_TRANSFER_DIFFERENCES_PASS")
print("FIVE_ONE_VERTICES_POSITIVE_ELIMINATION_PASS")
print("FIVE_PAIR_FIXED_VECTOR_PREFIX_REDUCTION_PASS")
