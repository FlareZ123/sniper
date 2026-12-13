#!/usr/bin/env python3
"""Exact rank-three diagonal Laguerre stability certificate at shift n=4.
Requires Python 3 and SymPy. All polynomial and determinant calculations are exact.
"""
from __future__ import annotations
import json
from pathlib import Path
import sympy as sp

z, c = sp.symbols("z c")

def rising(x, k):
    out = sp.Integer(1)
    for j in range(k):
        out *= x + j
    return sp.expand(out)

N = 5
P = sp.Poly(sum(sp.binomial(N, k) * rising(c + k, N-k) * z**k
                for k in range(N+1)), z, domain=sp.QQ.poly_ring(c))
Pexpr = P.as_expr()
Rexpr = -sp.expand(
    2*sp.diff(Pexpr,z,2)*Pexpr**2
    + z*sp.diff(Pexpr,z,3)*Pexpr**2
    - 2*sp.diff(Pexpr,z)**2*Pexpr
    - 3*z*sp.diff(Pexpr,z)*sp.diff(Pexpr,z,2)*Pexpr
    + 2*z*sp.diff(Pexpr,z)**3
)
R = sp.Poly(Rexpr, z, domain=sp.QQ.poly_ring(c))
assert R.degree() == 12
assert all(sp.Poly(R.nth(i),c).LC() > 0 for i in range(13))

a = [sp.factor(R.nth(i)) for i in range(R.degree(), -1, -1)]
deg = R.degree()
# Standard Hurwitz matrix: first row a_1,a_3,...; second row a_0,a_2,...
H = sp.Matrix(deg, deg,
              lambda i,j: a[2*j-i+1] if 0 <= 2*j-i+1 <= deg else 0)

records=[]
for k in range(1, deg+1):
    determinant = sp.factor(H[:k,:k].det(method="domain-ge"))
    unit, factor_data = sp.factor_list(determinant, c)
    assert unit > 0, (k, unit)
    factors=[]
    for factor, exponent in factor_data:
        poly=sp.Poly(factor,c)
        coeffs=[int(v) for v in reversed(poly.all_coeffs())]
        factors.append({"factor":str(factor),"exponent":int(exponent),
                        "coefficients_ascending":coeffs})
        if k <= 10:
            assert all(v >= 0 for v in coeffs) and any(v > 0 for v in coeffs)
    records.append({"k":k,"positive_rational_unit":str(unit),
                    "degree":int(sp.degree(determinant,c)),"factors":factors})

delta11=sp.factor(H[:11,:11].det(method="domain-ge"))
delta12=sp.factor(H.det(method="domain-ge"))
unit11, factors11=sp.factor_list(delta11,c)
unit12, factors12=sp.factor_list(delta12,c)
qfactors=[f for f,e in factors12 if sp.degree(f,c)==30]
assert len(qfactors)==1
q=sp.Poly(qfactors[0],c)
assert q.degree()==30 and q.LC()>0 and q.eval(0)<0
assert sp.factor(delta11 / (unit11*c*(c+1)**5*(c+2)**8*(c+3)**14*(c+4)**17*(c+5)**2*q.as_expr()))==1
assert sp.factor(delta12 / (unit12*c**2*(c+1)**7*(c+2)**11*(c+3)**17*(c+4)**20*(c+5)**3*q.as_expr()))==1
qcoeff=[int(q.nth(i)) for i in range(31)]
signs=[1 if x>0 else -1 if x<0 else 0 for x in reversed(qcoeff)]
signs=[x for x in signs if x]
changes=sum(signs[i]!=signs[i-1] for i in range(1,len(signs)))
assert changes==1
lo=sp.Rational(290288502102627,10**15)
hi=sp.Rational(290288502102629,10**15)
assert q.eval(lo)<0 and q.eval(hi)>0
root_decimal="0.290288502102628243051185563672..."  # diagnostic only; the rational bracket is the proof.

cert={
  "statement":"For n=4, the rank-three diagonal numerator is strictly Hurwitz iff c=b-2 exceeds the unique positive root of q(c).",
  "N":N,
  "P_coefficients_descending_in_z":[str(x) for x in a],
  "hurwitz_determinants":records,
  "critical_factor_coefficients_ascending":qcoeff,
  "critical_factor_degree":30,
  "descartes_positive_root_sign_changes":changes,
  "isolating_interval":{"lower_numerator":str(lo.p),"upper_numerator":str(hi.p),"denominator":str(lo.q)},
  "lower_sign":int(sp.sign(q.eval(lo))),
  "upper_sign":int(sp.sign(q.eval(hi))),
  "critical_root_decimal_diagnostic":root_decimal
}
Path("FiskShiftFourExact.json").write_text(json.dumps(cert,indent=2)+"\n")
print("PASS: exact degree-12 numerator and all 12 Hurwitz determinants reconstructed")
print("PASS: Delta_1,...,Delta_10 are positive for c>0")
print("PASS: Delta_11 and Delta_12 share the degree-30 factor with one positive root")
print("critical interval:", lo, hi)
print("critical root (diagnostic):", root_decimal)
