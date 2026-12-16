"""Exact first-jet checks for the anisotropic contact limitation.

The affine Hessians below reproduce Q_E, Q_F and their covariant first
derivatives at the north pole. No exact PDE on a neighborhood is asserted.
"""

import sympy as s

x, y, z = q = s.symbols("x y z", real=True)
eps, m = s.symbols("eps m", positive=True)
zero = dict.fromkeys(q, 0)
e = 1 + (x*x + y*y + z*z)/2 + x*x*y - y*z*z
f = eps * (m*y + (-x*x + z*z)/2
           - y*(x*x + z*z)/2 - y**3/6)
A = s.hessian(e, q)
B = s.hessian(f, q)
A0, B0 = A.subs(zero), B.subs(zero)
assert A0 == s.eye(3)
assert B0 == eps*s.diag(-1, 0, 1)

TA = [[[s.diff(A[i, j], q[k]).subs(zero) for k in range(3)]
       for j in range(3)] for i in range(3)]
TB = [[[s.diff(B[i, j], q[k]).subs(zero) for k in range(3)]
       for j in range(3)] for i in range(3)]
from itertools import permutations
for i in range(3):
    for j in range(3):
        for k in range(3):
            for a, b, c in permutations((i, j, k)):
                assert TA[i][j][k] == TA[a][b][c]
                assert TB[i][j][k] == TB[a][b][c]

assert A.diff(y).subs(zero) == s.diag(2, 0, -2)
assert B.diff(y).subs(zero) == -eps*s.eye(3)

# The unnormalized constant-equation residual, at its full spatial first jet.
R = s.trace(A * B.cofactor_matrix()) + eps**2*A.det()
assert s.simplify(R.subs(zero)) == 0
assert [s.simplify(s.diff(R, v).subs(zero)) for v in q] == [0, 0, 0]

# Simple generalized eigenvalue derivatives in the kernel direction.
lam = [-eps, s.Integer(0), eps]
dy = [s.simplify(B.diff(y)[j, j].subs(zero)
                 - lam[j]*A.diff(y)[j, j].subs(zero))
      for j in range(3)]
assert dy == [eps, -eps, eps]
assert s.simplify(dy[0] + dy[2]) == 2*eps

# The norm is locally Euclidean, including for the adapted Minkowski norm.
# Its composition with the gradient map has Hessian B^2 + eps*m*d_y B.
norm_hessian = s.simplify(B0*B0 + eps*m*B.diff(y).subs(zero))
assert norm_hessian == eps**2*s.diag(1-m, -m, 1-m)
C0 = B0.cofactor_matrix() + eps**2*A0.cofactor_matrix()
assert C0 == eps**2*s.diag(1, 0, 1)

print("PASS full symmetric third jets; residual and all three first derivatives")
print("PASS relative eigenvalue derivatives (eps,-eps,eps)")
print("PASS strict contact Hessian for m>1 and semidefinite C at contact")
