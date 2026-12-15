"""Exact rational-symbolic checks for the thin-triangle four-quad theorem."""
import sympy as S

u, a, X, Z, Y, t = S.symbols('u a X Z Y t')
half = S.Rational(1, 2)
x, z, y = half+t*X, half+t*Z, half+t*Y
p, q = a*x, 1+(a-1)*y
o = (1-2*u)*p+2*u*q
m, h = (o+q)/2, (z+y)/2
r = (S.Rational(1,4)-o*x+z*p)/z
s = (S.Rational(1,4)-m*z+h*o+z*r)/h

def area(*vertices):
    return S.expand(sum(v[0]*w[1]-v[1]*w[0]
                        for v,w in zip(vertices,vertices[1:]+vertices[:1]))/2)

def check(expr):
    assert S.factor(expr) == 0, S.factor(expr)

A, B, C = (a,1), (0,0), (1,0)
P, Q, O, T, R, U = (p,x),(q,y),(o,z),(m,h),(r,0),(s,0)
check(area(B,R,O,P)-S.Rational(1,8))
check(area(R,U,T,O)-S.Rational(1,8))
check(area(A,P,O,Q)+area(B,R,O,P)+area(R,U,T,O)+area(U,C,Q,T)-half)
check(area(A,P,O,Q).subs(t,0)-S.Rational(1,8))
A0 = S.diff(area(A,P,O,Q),t).subs(t,0)
check(4*A0+(2*X*u-2*Y*u+Y+Z))
check(r.subs(t,0)-(half-u)); check(s.subs(t,0)-(S.Rational(3,4)-u/2))
heights = [X,Z,(Z+Y)/2,Y]
d = [a/2,a/2+2*u-half,a/2+u-half,(a-1)/2]
K = d[0]**2+d[3]**2
KA = -X-Y+K
E = [hh+dd**2 for hh,dd in zip(heights,d)]
Rs = [E[i]+E[i+1]-KA for i in range(3)]
check(S.Matrix(Rs).jacobian([X,Z,Y]).det()-4)
check(Rs[0]-Rs[1]+Rs[2]-2*(X+Y))
sol = S.solve(Rs,[X,Z,Y]); assert set(sol)=={X,Z,Y}
G = 12*a*u-2*a+8*u**3+12*u**2-10*u+1
check(16*A0.subs(sol)-G)
check(sol[X]-(1-2*a-4*u**2)/8); check(sol[Y]+sol[X])
check(G.subs(u,0)-(1-2*a)); check(G.subs(u,S.Rational(1,6))+S.Rational(8,27))
D = (1-2*u)*X+2*u*Y-Z
check(D-4*A0-X-Y)
ell = (q-o).subs(t,0)
B1 = -2*S.diff(s-r,t).subs(t,0)-S.diff(q-o,t).subs(t,0)-(Y-Z)**2/(2*ell)
check(B1-(Y+Z-2*(Z-Y)*(r.subs(t,0)-m.subs(t,0))-(Y-Z)**2/(2*ell)))
BB = -X*(-8*X*u+4*X+4*a*u-2*a+12*u**2-4*u+1)
check(B1.subs({Y:-X,Z:(1-4*u)*X})-BB)
a0=S.solve(G,a)[0]; X0=sol[X].subs(a,a0)
check((6*u-1)**2*BB.subs({a:a0,X:X0})-2*u**2*(2*u-1)**2*(2*u+1)*(4*u-1))
print('PASS: area, leading perimeter, determinant, root and strict-center identities (exact symbolic arithmetic).')
