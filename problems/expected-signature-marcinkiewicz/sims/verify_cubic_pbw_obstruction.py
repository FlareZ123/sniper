#!/usr/bin/env python3
"""Exact symbolic certificate for the cubic-PBW expected-signature obstruction.

Requires SymPy 1.14.0. All calculations are over exact integer/rational
polynomial expressions; no floating-point eigenvalue computation is used.
"""
from itertools import permutations
import sympy as sp

I2 = sp.eye(2)
M = sp.Matrix([[-1, -1], [1, -1]])
N = sp.Matrix([[-1, -1], [1, 0]])
Z = M * N - N * M

def D(A):
    """Matrix of T -> A*T + T*A^T under column-major vec."""
    return sp.kronecker_product(I2, A) + sp.kronecker_product(A, I2)

DM, DN, DZ = D(M), D(N), D(Z)

def sym_xxz(A, C):
    return A*A*C + A*C*A + C*A*A

def sym_xyz(A, B, C):
    return sum((p*q*r for p, q, r in permutations((A, B, C))), sp.zeros(A.rows))

def sym_yyz(B, C):
    return B*B*C + B*C*B + C*B*B

# Exact limiting witness.
Bxx = sym_xxz(M, Z)
Cxx = sym_xxz(DM, DZ)
Byy = sym_yyz(N, Z)
Cyy = sym_yyz(DN, DZ)
assert Z == sp.Matrix([[0, -1], [-1, 0]])
assert Bxx == sp.Matrix([[0, -2], [-2, 0]])
assert Bxx**2 == 4 * sp.eye(2)
assert sp.trace(Bxx) == 0
assert Byy == sp.zeros(2)
assert Cxx == sp.Matrix([
    [0, -8, -8, -24],
    [-8, 0, 0, -8],
    [-8, 0, 0, -8],
    [24, -8, -8, 0],
])
assert Cyy == sp.Matrix([
    [0, -3, -3, -12],
    [-3, 0, 0, 3],
    [-3, 0, 0, 3],
    [12, 3, 3, 0],
])
assert Cxx**3 + 320 * Cxx == sp.zeros(4)

# After diagonalizing a nonzero quadratic q, write q = a*x^2 + c*y^2.
# Rescale y -> t*y. Then z=[x,y] rescales by t.
a, c, t = sp.symbols("a c t", real=True)
lam = sp.symbols("lam")
B_t = sp.simplify(a*t*Bxx + c*t**3*Byy)
C_t = sp.simplify(a*t*Cxx + c*t**3*Cyy)

K = 320*a**2*t**2 + 576*a*c*t**4 + 108*c**2*t**6
charpoly_C = sp.factor(C_t.charpoly(lam).as_expr())
assert sp.expand(charpoly_C - lam**2 * (lam**2 + K)) == 0
assert sp.expand(B_t.charpoly(lam).as_expr() - (lam**2 - 4*a**2*t**2)) == 0
assert sp.simplify(B_t - sp.Matrix([[0, -2*a*t], [-2*a*t, 0]])) == sp.zeros(2)

print("SymPy", sp.__version__)
print("Z =")
print(Z)
print("B_xxz =")
print(Bxx)
print("C_xxz =")
print(Cxx)
print("C_yyz =")
print(Cyy)
print("B_t =")
print(B_t)
print("C_t characteristic polynomial =")
print(charpoly_C)
print("K(t)/t^2 ->", sp.limit(K/t**2, t, 0))
print("All exact symbolic assertions passed.")
