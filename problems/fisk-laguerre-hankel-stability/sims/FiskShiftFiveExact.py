#!/usr/bin/env python3
"""Exact rank-three diagonal Laguerre stability certificate at shift n=5."""
from __future__ import annotations
import json
from pathlib import Path
import sympy as sp
z,c=sp.symbols('z c')
def rising(x,k):
 out=sp.Integer(1)
 for j in range(k): out*=x+j
 return sp.expand(out)
N=6
P=sp.Poly(sum(sp.binomial(N,k)*rising(c+k,N-k)*z**k for k in range(N+1)),z,domain=sp.QQ.poly_ring(c))
Pexpr=P.as_expr()
Rexpr=-sp.expand(2*sp.diff(Pexpr,z,2)*Pexpr**2+z*sp.diff(Pexpr,z,3)*Pexpr**2-2*sp.diff(Pexpr,z)**2*Pexpr-3*z*sp.diff(Pexpr,z)*sp.diff(Pexpr,z,2)*Pexpr+2*z*sp.diff(Pexpr,z)**3)
R=sp.Poly(Rexpr,z,domain=sp.QQ.poly_ring(c))
assert R.degree()==15
assert all(sp.Poly(R.nth(i),c).LC()>0 for i in range(16))
a=[sp.factor(R.nth(i)) for i in range(15,-1,-1)]
deg=R.degree()
H=sp.Matrix(deg,deg,lambda i,j:a[2*j-i+1] if 0<=2*j-i+1<=deg else 0)
records=[]
for k in range(1,deg+1):
 det=sp.factor(H[:k,:k].det(method='domain-ge'))
 unit,factors=sp.factor_list(det,c)
 assert unit>0,(k,unit)
 entries=[]
 for f,e in factors:
  pp=sp.Poly(f,c); coeffs=[int(v) for v in reversed(pp.all_coeffs())]
  entries.append({'factor':str(f),'exponent':int(e),'coefficients_ascending':coeffs})
  if k<=13: assert all(v>=0 for v in coeffs) and any(v>0 for v in coeffs),(k,f,coeffs)
 records.append({'k':k,'positive_rational_unit':str(unit),'degree':int(sp.degree(det,c)),'factors':entries})
d14=sp.factor(H[:14,:14].det(method='domain-ge'))
d15=sp.factor(H.det(method='domain-ge'))
u14,f14=sp.factor_list(d14,c); u15,f15=sp.factor_list(d15,c)
qf=[f for f,e in f14 if sp.degree(f,c)==49]
assert len(qf)==1
q=sp.Poly(qf[0],c)
assert q.degree()==49 and q.LC()>0 and q.eval(0)<0
assert sp.factor(d14/(u14*c*(c+6)**2*(c+1)**5*(c+2)**8*(c+3)**14*(c+4)**17*(c+5)**23*q.as_expr()))==1
assert sp.factor(d15/(u15*c**2*(c+6)**3*(c+1)**7*(c+2)**11*(c+3)**17*(c+4)**20*(c+5)**26*q.as_expr()))==1
qcoeff=[int(q.nth(i)) for i in range(50)]
signs=[1 if x>0 else -1 if x<0 else 0 for x in reversed(qcoeff)]
signs=[x for x in signs if x]
changes=sum(signs[i]!=signs[i-1] for i in range(1,len(signs)))
assert changes==1
lo=sp.Rational(292578617882677649,10**18)
hi=sp.Rational(292578617882677650,10**18)
assert q.eval(lo)<0 and q.eval(hi)>0
root_decimal='0.2925786178826776498479826918743802246957...'
cert={'statement':'For n=5, the rank-three diagonal numerator is strictly Hurwitz iff c=b-2 exceeds the unique positive root of q(c).','N':N,'P_coefficients_descending_in_z':[str(x) for x in a],'hurwitz_determinants':records,'critical_factor_coefficients_ascending':qcoeff,'critical_factor_degree':49,'descartes_positive_root_sign_changes':changes,'isolating_interval':{'lower_numerator':str(lo.p),'upper_numerator':str(hi.p),'denominator':str(lo.q)},'lower_sign':int(sp.sign(q.eval(lo))),'upper_sign':int(sp.sign(q.eval(hi))),'critical_root_decimal_diagnostic':root_decimal}
Path('FiskShiftFiveExact.json').write_text(json.dumps(cert,indent=2)+'\n')
print('PASS: exact degree-15 numerator and all 15 Hurwitz determinants reconstructed')
print('PASS: Delta_1,...,Delta_13 are positive for c>0')
print('PASS: Delta_14 and Delta_15 share a degree-49 factor with one positive root')
print('critical interval:',lo,hi)
print('critical root (diagnostic):',root_decimal)
