#!/usr/bin/env python3
"""Exact split-coordinate identities for the quadratic-skew obstruction."""
import sympy as sp
x, y, t, a, b, c, d, e, f, v = sp.symbols('x y t a b c d e f v')
l = (x, y, -x-y)
G = sp.Matrix([[0,l[2],l[1]],[l[2],0,l[0]],[l[1],l[0],0]])
S = sp.Matrix([[-b-c,c,b],[c,-a-c,a],[b,a,-a-b]])
K = sp.Matrix([[0,f,-e],[-f,0,d],[e,-d,0]])
A = S+K
P = sp.Poly((G+t*A).det(),t)
Z = (-(b+c)/2,-(a+c)/2,-(a+b)/2)
Q = sp.Poly(2*sp.prod(l[i]+t*Z[i] for i in range(3)),t)
assert sp.expand(P.nth(0)-Q.nth(0)) == 0
assert sp.expand(P.nth(1)-Q.nth(1)) == 0
D = sp.Poly(2*(P.nth(2)-Q.nth(2)), x,y)
assert sp.expand(D.coeff_monomial(x)-(c*c-a*a+4*e*(f-d))) == 0
assert sp.expand(D.coeff_monomial(y)-(c*c-b*b+4*d*(f-e))) == 0
assert sp.expand(A.det()+a*(f-e)**2+b*(d-f)**2+c*(d-e)**2)==0
R=sp.expand(4*(P.nth(3)-Q.nth(3)))
assert sp.expand(R-4*A.det()-(a+b)*(a+c)*(b+c))==0
basis=[a*a-v-4*e*f,b*b-v-4*d*f,c*c-v-4*d*e]
_, residual=sp.reduced(R,basis,a,b,c,d,e,f,v)
assert sp.Poly(residual,a,b,c).coeff_monomial(a*b*c)==2
assert set(sp.Poly(residual,a,b,c).monoms()) <= {(1,1,1),(1,0,0),(0,1,0),(0,0,1)}
assert max(sum((1,1,1,0,0,0,2)[i]*power for i,power in enumerate(m)) for m in sp.Poly(residual,a,b,c,d,e,f,v).monoms())<=3
print('PASS: determinant, all split-pencil coefficient identities, and multiquadratic norm nonvanishing/weight inputs')
