"""Exact algebra for the Agent 5 Hopf critical-fiber partial theorem.

Requires SymPy. This checks only the displayed finite matrix identities;
the smooth Beltrami and global index arguments remain prose.
Run: python3 SchneiderHopfFiber5.py
"""

import sympy as sp

E, ell = sp.symbols("E ell", real=True)
ar, ai, sr, si = sp.symbols("ar ai sr si", real=True)
pr, pi, ur, ui, vr, vi, wr, wi = sp.symbols(
    "pr pi ur ui vr vi wr wi", real=True
)
I = sp.I
a = ar + I * ai
b = sp.conjugate(a)
s = sr + I * si
p = pr + I * pi
u = ur + I * ui
v = vr + I * vi
w = wr + I * wi
V = v - 2 * a * p
W = w + 4 * b * p

d = sp.Matrix([2 * ai, 2 * ar])
M = sp.Matrix([[2 * ell + 2 * sr, -2 * si],
               [-2 * si, 2 * ell - 2 * sr]])
A0 = (M + d * d.T).row_join(d).col_join(d.T.row_join(sp.ones(1)))
A = E * A0
H = sp.Matrix([[u + 2 * v + w, I * (u - w)],
               [I * (u - w), -u + 2 * v - w]])
c = sp.Matrix([2 * I * p, 2 * p])
C = H.row_join(c).col_join(c.T.row_join(sp.zeros(1)))
T = sp.eye(3)
T[2, 0], T[2, 1] = -d[0], -d[1]
Hnew = sp.Matrix([[u + 2 * V + W, I * (u - W)],
                  [I * (u - W), -u + 2 * V - W]])
Cnew = Hnew.row_join(c).col_join(c.T.row_join(sp.zeros(1)))

checks = []


def verify(name, expression):
    values = list(expression) if isinstance(expression, sp.MatrixBase) else [expression]
    assert all(sp.expand(x) == 0 for x in values), name
    checks.append(name)


def q(B):
    return sp.expand(sp.trace(A * B.cofactor_matrix()))


verify("Schur gauge", T.T * A0 * T - M.row_join(sp.zeros(2, 1)).col_join(
    sp.zeros(1, 2).row_join(sp.ones(1))))
verify("curvature shear", T.T * C * T - Cnew)
verify("gauge determinant", A.det() - 4 * E**3 * (ell**2 - s * sp.conjugate(s)))
verify("weight-two equation", q(C) - 4 * E * (V**2 - u * W - 4 * s * p**2))

Cbar = sp.conjugate(C)
mixed = (q(C + Cbar) - q(C) - q(Cbar)) / 2
expected = E * (4 * V * sp.conjugate(V) - 2 * u * sp.conjugate(u)
                - 2 * W * sp.conjugate(W) - 16 * ell * p * sp.conjugate(p))
verify("mixed zero-weight equation", mixed - expected)
verify("real-part polarization", q((C + Cbar) / 2)
       - (q(C) + q(Cbar) + 2 * mixed) / 4)

r, t = sp.symbols("r t", real=True)
verify("zero-fiber gap", 2 * r * t - r**2 - t**2 + (r - t)**2)
verify("zero-fiber Jacobian", t**2 - r * t - t * (t - r))

# The fixed CR convention is checked on an explicit weight-one polynomial.
z1, z2, bz1, bz2 = sp.symbols("z1 z2 bz1 bz2")


def P(f):
    return sp.expand(-z2 * sp.diff(f, bz1) + z1 * sp.diff(f, bz2))


def Q(f):
    return sp.expand(-bz2 * sp.diff(f, z1) + bz1 * sp.diff(f, z2))


G = z1**2 * bz2
verify("weight-three orientation example", P(G) - z1**3)
verify("positive zero companion", Q(Q(G)) - 2 * bz2**3)
verify("commutator sign", Q(P(G)) - P(Q(G)) - G)
verify("second-derivative compatibility", P(Q(Q(G))) - Q(Q(P(G))))

print("PASS", len(checks), "exact algebraic checks")
for name in checks:
    print(" -", name)
