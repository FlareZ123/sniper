"""Exact resultant reduction of the 1:3:5 collinear branch with b0 != 0.
Run from this directory with Python 3 and SymPy.
"""
from SchneiderCollinearNonzero33 import R, P, b0, vs, coeff
from time import time

# P[0] is quadratic and P[1] is linear in b0.
R5 = R.drop(*vs[5:])
p20, p21, p22 = (coeff(P[0], b0, k).set_ring(R5) for k in range(3))
p30, p31 = (coeff(P[1], b0, k).set_ring(R5) for k in range(2))
a, A, c, u = R5.gens
t0 = time()
res = p22*p30*p30 - p21*p30*p31 + p20*p31*p31
assert max(map(sum, res)) == 10 and len(res) == 764
content, factors = res.factor_list()
assert content == -14762250000
assert len(factors) == 2 and all(e == 1 for _, e in factors)
factors.sort(key=lambda item: max(map(sum, item[0])))
F, G = factors[0][0], factors[1][0]
F_expected = 18225*a**2 - 5670*a*u - 5340*a - 480*A - 121*c**2 + 462*c*u - 68*c + 816*u - 160
assert F == F_expected
assert max(map(sum, F)) == 2 and max(map(sum, G)) == 8
assert len(G) == 391
# On F=0, the constant coefficient of P[1] vanishes but its
# linear coefficient does not; b0 != 0 then forces this cubic remainder.
assert p30.rem(F) == 0
H = p31.rem(F)
assert H != 0 and max(map(sum, H)) == 3 and len(H) == 25
print("Exact resultant factorization PASS")
print("elapsed_seconds", round(time()-t0, 3))
print("Res_b0(P2,P3) =", content, "* F * G")
print("F =", F.as_expr())
print("G_degree", max(map(sum, G)), "G_terms", len(G))
print("G =", G.as_expr())
print("H = p31 mod F =", H.as_expr())
