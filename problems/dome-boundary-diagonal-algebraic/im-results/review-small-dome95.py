#!/usr/bin/env python3
"""Independent exact audit of the displayed prism-core polynomials.
Requires Python 3 and SymPy. All polynomial and finite-field operations are exact.
"""
from itertools import combinations
import sympy as s

x, y, z = s.symbols("x y z")
p = 101

def core_matrix(params):
    D = s.zeros(6)
    for i, j in combinations(range(6), 2):
        if (i < 3) == (j < 3) or j == i + 3:
            D[i, j] = D[j, i] = 1
    for i, a in enumerate(params):
        j = (i + 1) % 3
        D[i, j + 3] = D[j + 3, i] = 4 - a
        D[j, i + 3] = D[i + 3, j] = 4 - 4 / a
    return D

def schur_minors(D, multipliers):
    G = s.Matrix(5, 5, lambda i, j:
        (D[0, i + 1] + D[0, j + 1] - D[i + 1, j + 1]) / 2)
    E = G[:2, :2]
    C = G[:2, 2:]
    H = s.cancel(G[2:, 2:] - C.T * E.inv() * C)
    minors = [H.extract([0, 1], [0, 1]).det(),
              H.extract([0, 2], [0, 2]).det(),
              H.extract([0, 2], [1, 2]).det()]
    return [s.Poly(s.cancel(m * q), x, y, z, domain=s.ZZ).as_expr()
            for m, q in zip(multipliers, minors)]

P, Q, R = schur_minors(core_matrix((x, y, z)),
                       (12*x**2*y**2, 12*x**2*z**2, 12*x*y*z**2))
expected = {
    "P": [
        -15*x**4*y**2+108*x**3*y**2+32*x**3*y-312*x**2*y**2-32*x**2*y+432*x*y**2-128*x*y-256*x-240*y**2+128*y+256,
        2*x*y*(x-4)*(x**2*y-16*x-4*y+16),
        x**3*y**2*(x-4)],
    "Q": [
        -16*(3*x-4)*(5*x+4),
        16*(2*x**2*y+27*x**2-8*x*y-8*x-16),
        -8*x*(x*y+39*x-20*y+4),
        -4*x*(x*y**2+2*x*y-27*x+8*y-8),
        x**2*(y-3)*(y+5)],
    "R": [
        -32*(5*x*y-2*x-8*y+8),
        -4*(x**2*y**2-10*x**2*y+7*x*y**2-78*x*y+68*x+4*y**2+56*y-48),
        2*(2*x**2*y**3-7*x**2*y**2-13*x**2*y-5*x*y**3+39*x*y**2-108*x*y+116*x+20*y**2-52*y+32),
        -x*(x*y**3-3*x*y**2-4*x*y-y**3+17*y**2-58*y+60)]}

for name, poly in (("P", P), ("Q", Q), ("R", R)):
    coeff = s.Poly(poly, z).all_coeffs()[::-1]
    coeff += [0] * (len(expected[name]) - len(coeff))
    assert all(s.expand(a - b) == 0 for a, b in zip(coeff, expected[name]))
    print(name, "exact coefficient expansion PASS",
          "bidegree", (s.degree(poly, y), s.degree(poly, z)))

# Rotate both triangles simultaneously: (x,y,z) -> (y,z,x).
D = core_matrix((x, y, z))
perm = [1, 2, 0, 4, 5, 3]
Dr = D.extract(perm, perm)
Pr, Qr, Rr = schur_minors(Dr,
                           (12*y**2*z**2, 12*y**2*x**2, 12*y*z*x**2))
cyclic = {x: y, y: z, z: x}
assert s.expand(Pr - P.subs(cyclic, simultaneous=True)) == 0
assert s.expand(Qr - Q.subs(cyclic, simultaneous=True)) == 0
assert s.expand(Rr - R.subs(cyclic, simultaneous=True)) == 0
print("cyclic relabelling of all three Schur minors PASS")

A = [-25,-25,32,-36,19,-49,-40,-41,-30,22,26,-34,-43]
B = [32,-17,0,-20,20,7,-17,7,-29,-42,-50,-30,38]
U = [16,35,-43,32,-32,-34,-21,11,3,32,-9,-13]
V = [22,-40,7,-46,16,9,-10,7,37,11,-20,-28]
Am = s.Poly(s.resultant(P, Q, z).subs(x, 3), y, modulus=p)
Bm = s.Poly(s.resultant(P, R, z).subs(x, 3), y, modulus=p)
assert list(reversed(Am.all_coeffs())) == A
assert list(reversed(Bm.all_coeffs())) == B
Um = s.Poly(sum(c*y**i for i, c in enumerate(U)), y, modulus=p)
Vm = s.Poly(sum(c*y**i for i, c in enumerate(V)), y, modulus=p)
assert Um*Am + Vm*Bm == s.Poly(1, y, modulus=p)

def det_mod(M):
    M = [[int(v) % p for v in row] for row in M]
    d = 1
    for i in range(len(M)):
        k = next((k for k in range(i, len(M)) if M[k][i]), None)
        if k is None:
            return 0
        if k != i:
            M[i], M[k] = M[k], M[i]
            d = -d
        a = M[i][i]
        d = d*a % p
        inv = pow(a, -1, p)
        for k in range(i+1, len(M)):
            b = M[k][i]*inv % p
            for j in range(i, len(M)):
                M[k][j] = (M[k][j] - b*M[i][j]) % p
    return d % p

def sylvester(a, b):
    m, n = len(a)-1, len(b)-1
    return ([[0]*i+a+[0]*(n-1-i) for i in range(n)] +
            [[0]*i+b+[0]*(m-1-i) for i in range(m)])

F3 = det_mod(sylvester(list(reversed(A)), list(reversed(B))))
assert F3 == 22
print("mod-101 final resultant Res_y(A,B) at x=3 =", F3)
print("mod-101 Bezout certificate PASS; A and B are coprime")
