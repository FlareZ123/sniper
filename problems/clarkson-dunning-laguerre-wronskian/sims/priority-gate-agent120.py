"""Exact insufficiency witness for the displayed MR-v3 coefficient/coalescence data.

This is not a perturbation of the actual Laguerre Wronskian. It shows that
Theorem 2's displayed coefficient-degree/top-three/constant-term conclusions,
together with the exact specializations at the critical integer parameters,
do not by themselves determine the discriminant.
"""
import sympy as sp

z, alpha = sp.symbols("z alpha")
P = (
    z**4
    - 4 * (alpha + 2) * z**3
    + 6 * (alpha + 2)**2 * z**2
    - 4 * (alpha + 1) * (alpha + 2) * (alpha + 3) * z
    + (alpha + 1) * (alpha + 2)**2 * (alpha + 3)
)
R = (alpha + 1) * (alpha + 2) * (alpha + 3)
Q = sp.expand(P + R * z)

p = sp.Poly(P, z)
q = sp.Poly(Q, z)
# Theorem 2: deg_alpha [z^k] <= 4-k; leading three and constant fixed.
for k in range(5):
    assert sp.degree(p.nth(k), alpha) <= 4 - k
    assert sp.degree(q.nth(k), alpha) <= 4 - k
for k in (0, 2, 3, 4):
    assert sp.expand(p.nth(k) - q.nth(k)) == 0
# Section 4.4's exact critical-parameter polynomial identities are preserved.
for j in (1, 2, 3):
    assert sp.expand(P.subs(alpha, -j) - Q.subs(alpha, -j)) == 0

D = sp.factor(sp.discriminant(P, z))
D_alt = sp.factor(sp.discriminant(Q, z))
assert sp.expand(D - 6912 * (alpha + 1) * (alpha + 2)**4 * (alpha + 3)) == 0
assert D.subs(alpha, 0) == 331776
assert D_alt.subs(alpha, 0) == 2501712
assert D_alt.subs(alpha, 0) != D.subs(alpha, 0)

print("PASS: displayed coefficient bounds, top three coefficients,")
print("      constant term, and all three critical specializations are preserved.")
print("Original discriminant:", D)
print("Perturbed discriminant:", D_alt)
print("At alpha=0:", D.subs(alpha, 0), "versus", D_alt.subs(alpha, 0))
