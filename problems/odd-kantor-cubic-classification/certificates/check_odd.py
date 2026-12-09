"""Symbolic replay of the odd cubic classification normal form and source discrepancy."""
import sympy as s
from itertools import product
x,y,z,U,V,W,k,a,b,c=s.symbols('x y z U V W k a b c')
r=s.Rational
u=s.Matrix([x,y,z]);d=s.Matrix([U,V,W])
S=s.diag(0,1,3)
A=s.Matrix([[0,0,0],[0,0,1],[0,-1,0]])
M=S+A;Q=(u.T*S*u)[0];qd=(d.T*S*d)[0]
ell=a*x+b*y+c*z;elld=a*U+b*V+c*W
P3=k*Q*(S/3-A)*u
P2=Q*s.Matrix([a,b,c])-2*ell*A*u
P1=ell*s.Matrix([a,b,c])/k
H=s.expand(d.dot(P3.subs(dict(zip(u,d)),simultaneous=True)))
assert s.expand(H-k*qd**2/3)==0
assert s.expand((d.T*P3.jacobian(u)*d)[0]-k*(u.T*M*d)[0]**2)==0
assert s.expand((d.T*P2.jacobian(u)*d)[0]-2*elld*(u.T*M*d)[0])==0
assert s.expand(d.dot(P1.subs(dict(zip(u,d)),simultaneous=True))-elld**2/k)==0
F=(P3+P2+P1).subs({k:-3,a:-3,b:0,c:0}).applyfunc(s.expand)
assert F==s.Matrix([-3*x-3*y*y-9*z*z,6*x*z-y**3+3*y*y*z-3*y*z*z+9*z**3,
                    -6*x*y-3*y**3-3*y*y*z-9*y*z*z-9*z**3])
for p in (5,7,11,13,17,19):
    for b0,c0 in product(range(p),repeat=2):
        perm=len({(t**3+b0*t*t+c0*t)%p for t in range(p)})==p
        assert perm==((p%3==2) and (b0*b0-3*c0)%p==0)
C,eps=s.symbols('C eps')
expr=(-U**2-(4*y+2+2*C+4*eps*z/3)*U-4*y*y-4*y-r(4,3)-r(4,9)*z*z
      +4*eps*(2*y+1+C)*z/3-4*C*y-2*C-C*C)
Disc=s.expand(s.rem(s.discriminant(expr,U),eps**2-1,eps))
assert s.expand(Disc-(32*eps*(2*y+1+C)*z/3-r(4,3)))==0
print('PASS: normal form, canonical map, all six prime-field monic cubics, (14) discriminant')
