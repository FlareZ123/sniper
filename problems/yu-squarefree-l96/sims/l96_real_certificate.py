"""Exact polynomial certificate for the doubled triple multiplicity case.
Requires SymPy 1.14.0. No floating point, no numerical search.
"""
import itertools
import sympy as S
from sympy.polys.matrices import DomainMatrix

x, z, y, t = V = S.symbols('x z y t')
a = [1, 1, x, x, z, z]
b = [1, 1, y, y, t, t]
E = []
for j in (0, 2, 4):
    for A, B in ((a, b), (b, a)):
        E.append(S.expand(sum(
            A[i]*A[k]*B[l] + A[i]*A[l]*B[k] + A[k]*A[l]*B[i]
            for i,k,l in itertools.combinations([i for i in range(6) if i != j], 3)
        )))
# Find rational polynomials P_i of degree <=4 such that sum P_i E_i=x.
mons = [m for m in itertools.product(range(5), repeat=4) if sum(m) <= 4]
mon = [S.prod(v**k for v,k in zip(V,m)) for m in mons]
cols = [S.Poly(e*p, *V) for e in E for p in mon]
unit = (1,0,0,0)
rows = sorted(set(k for c in cols for k in c.monoms()) | {unit})
M = DomainMatrix.from_Matrix(S.Matrix([
    [c.coeff_monomial(k) for c in cols] + [int(k==unit)] for k in rows
])).to_field()
R, piv = M.rref()
assert len(cols) not in piv, 'No certificate found'
R = R.to_Matrix()
coeff = [S.Integer(0)]*len(cols)
for i,j in enumerate(piv):
    coeff[j] = R[i,-1]
L = S.ilcm(*[c.q for c in coeff])
P = [S.expand(sum(L*coeff[i*len(mons)+k]*p for k,p in enumerate(mon))) for i in range(6)]
assert L > 0 and all(S.Poly(p,*V).domain == S.ZZ for p in P)
# This exact polynomial identity is the entire contradiction; finding the
# certificate by linear algebra is merely a way to avoid storing long P_i.
assert S.Poly(sum(p*e for p,e in zip(P,E))-L*x,*V).is_zero
print(f'PASS: exact identity sum(P_i E_i) = {L}*x; {sum(len(S.Poly(p,*V).terms()) for p in P)} multiplier terms; system {M.shape}')
