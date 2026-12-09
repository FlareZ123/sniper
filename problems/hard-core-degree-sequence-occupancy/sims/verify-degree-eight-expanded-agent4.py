#!/usr/bin/env python3
"""Exact scalar certificate for expanded degree-eight switching."""
import sympy as s
x,t=s.symbols('x t', nonnegative=True)
w=lambda d:1/(1+(d+1)*x)
eta=w(2)-2*w(8)
c=3*(w(3)-2*w(8))
lo,hi=s.Rational(7,6),s.Rational(8,5)
W3=[(5,8),(6,6),(6,7),(6,8),(7,7),(7,8),(8,8)]
W4=[(7,8),(8,8)]
g=lambda d,a,b:w(a)+w(b)-w(d)
checks={
 'degree2-low':w(3)+w(8)-w(2)-c,
 'degree5-plus':w(8)-w(5)/2-c,
 'degree4-triple':w(8)-w(4)/3-c,
 'degree3-triple':w(8)-w(3)/3-c,
 'degree3-nonweak-48':g(3,4,8)-2*c,
 'degree3-nonweak-57':g(3,5,7)-2*c,
 'degree4-nonweak-77':g(4,7,7)-2*c,
 'degree4-nonweak-68':g(4,6,8)-2*c,
 'private-degree4-2label':w(2)+w(8)-w(4)-2*c,
 'private-one-degree4label':w(4)+w(8)-w(7)-2*c,
 'private-two-degree4labels':2*w(4)-w(7)-2*c,
 'degree4-endpoint-zero-deficit':w(4)+w(8)-w(2),
 'dense-degree2label':w(2)-eta-c-w(4)/2,
}
for a in range(4,8):
 checks[f'edge-budget-{a}']=c*(a-2)-(w(2)-w(a)-w(8))
for a,b in W3:
 z=g(3,a,b)
 if (a,b)!=(8,8):
  checks[f'weak3-positive-{a}{b}']=z
  checks[f'weak3-source-{a}{b}']=(a-7)*c+2*z
 for i,B in enumerate((0,4*c-2*z,4*c-3*z)):
  checks[f'dense3-{a}{b}-{i}']=w(3)-c-w(a)/2-B
for a,b in W4:
 z=g(4,a,b)
 checks[f'weak4-positive-{a}{b}']=z
 if (a,b)!=(8,8):checks[f'weak4-source-{a}{b}']=5*z-(14-a)*c
 for i,B in enumerate((0,10*c-5*z)):
  if (a,b,i)==(8,8,1):continue
  checks[f'dense4-{a}{b}-{i}']=w(4)-c-w(a)/2-B

def interval(expr,lo=lo):
 num,den=s.fraction(s.factor(expr))
 def coeffs(p):
  p=s.Poly(p,x);d=max(0,p.degree()) if not p.is_zero else 0
  return s.Poly(s.expand(sum(co*(lo+hi*t)**i*(1+t)**(d-i) for (i,),co in p.terms())),t).all_coeffs()
 dc=coeffs(den);nc=coeffs(num)
 assert all(v>=0 for v in dc) and dc[-1]>0 and dc[0]>0,(expr,dc)
 assert all(v>=0 for v in nc),(expr,nc)
 if num!=0:assert any(v>0 for v in nc)
 return nc
for name,expr in checks.items():
 interval(expr,s.Rational(6,5) if name=="edge-budget-7" else lo)
 print('PASS',name,s.factor(expr))
assert s.cancel(c-eta/6-(42*x*x-35*x-17)/(6*(1+3*x)*(1+4*x)*(1+9*x)))==0
assert s.cancel(c+3*g(3,8,8))==0
P=-70*x*x+97*x+23
assert s.cancel(5*g(4,8,8)-6*c-P/((1+4*x)*(1+5*x)*(1+9*x)))==0
D=-238*x*x+331*x+77
assert s.cancel(w(4)-c-w(8)/2-(10*c-5*g(4,8,8))-D/(2*(1+4*x)*(1+5*x)*(1+9*x)))==0
assert s.expand(D-s.Rational(17,5)*P-s.Rational(6,5)*(x-1))==0
assert P.subs(x,hi)<0 and P.subs(x,s.Rational(3,2))>0
print('PASS',len(checks),'interval inequalities and exact boundary identities')
