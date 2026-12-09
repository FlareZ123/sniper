"""Symbolic replay of the five-parameter characteristic-two Kantor equivalence.
Requires Python 3 and SymPy. All equalities are formal polynomial identities mod 2.
"""
import sympy as s
x,y,z,C,D,a,b,c,U,V,W,S,T,r1,r2,r3,h1,h2,h3=s.symbols(
    'x y z C D a b c U V W S T r1 r2 r3 h1 h2 h3')
def red(p):
    return s.Poly(p,*sorted(p.free_symbols,key=str),modulus=2).as_expr() if p.free_symbols else int(p)%2
F=s.Matrix([x+y*y+z*z+y*z,y**3+z**3+x*z,z**3+y*y*z+y*z*z+x*y])
u=s.Matrix([x,y,z])
h=s.Matrix([0,C,C+D])
Fh=F.subs(dict(zip(u,h)),simultaneous=True)
G=s.Matrix([x+y*y+z*z+y*z+c*y+a*z,
    y**3+z**3+C*y*y+(C+D)*z*z+x*z+c*x+C*C*y+b*z,
    z**3+y*y*z+y*z*z+(C+D)*y*y+D*z*z+x*y+a*x+b*y+D*D*z])
M=s.Matrix([[0,c+C+D,a+C],[c+C+D,0,b+C*C+D*D],[a+C,b+C*C+D*D,0]])
assert all(red(p)==0 for p in G-F.subs(dict(zip(u,u+h)),simultaneous=True)-Fh-M*u)
d=s.Matrix([U,V,W])
R=U+(V+W)*y+W*z
N=V*V+V*W+W*W
assert red(d.dot(F.subs(dict(zip(u,u+d)),simultaneous=True)-F)-R*R-R*N-N*N)==0
v=s.Matrix([r1,r2,r3])
k=s.Matrix([h1,h2,h3])
Q=S*T+u.dot(v)
Qt=S*(T+h.dot(v)+k.dot(u)+S*h.dot(k))+(u+S*h).dot(v+S*k)
assert red(Qt-Q)==0
assert red(u.dot(M*u))==0
print('PASS: 3 parameter identities, norm identity, translation isometry, alternating shear')
