"""Exact rational contraction certificate for a four-quad equilateral dissection.

No numerical solver, approximate square root, or floating-point comparison is used.
All polynomial derivatives, matrix inverses, and bounds are over Q (SymPy).
"""
import sympy as S

v = S.symbols('x z y o r s dPO dOQ dRO dST')
x,z,y,o,r,s,dPO,dOQ,dRO,dST = v
R = S.Rational
mu = S.symbols("mu")
H2 = R(3,4)
A,B,C = (R(1,2),1),(0,0),(1,0)
P,Q,O = (x/2,x),(1-y/2,y),(o,z)
T = tuple((1-mu)*oo+mu*qq for oo,qq in zip(O,Q))
U,V = (r,0),(s,0)
cells = [(A,P,O,Q),(B,U,O,P),(U,V,T,O),(V,C,Q,T)]

def area2(poly):
    return sum(a[0]*b[1]-a[1]*b[0] for a,b in zip(poly,poly[1:]+poly[:1]))

def norm2(a,b):
    return (a[0]-b[0])**2+H2*(a[1]-b[1])**2

pA = 2-x-y+dPO+dOQ
pB = r+x+dPO+dRO
pL = s-r+dRO+dST+mu*dOQ
pR = 1-s+y+dST+(1-mu)*dOQ
F = S.Matrix([area2(poly)-R(1,4) for poly in cells[:3]]+
             [pB-pA,pL-pA,pR-pA,
              dPO**2-norm2(P,O),dOQ**2-norm2(O,Q),
              dRO**2-norm2(U,O),dST**2-norm2(V,T)])
assert S.expand(sum(area2(poly) for poly in cells)-1)==0
Fmu = F.diff(mu).subs(mu,R(7,10))
F = F.subs(mu,R(7,10))
cells = [tuple(tuple(S.sympify(t).subs(mu,R(7,10)) for t in a) for a in poly) for poly in cells]
assert all(S.Poly(f,*v).total_degree()<=2 for f in F)

c = S.Matrix([R(n,10**12) for n in [723803268176,471550979490,
    243471728227,547615566335,51509029718,249176242958,
    286728229323,385153975949,642566681651,594765530814]])
eps = R(1,10**8)
at = dict(zip(v,c))
J = F.jacobian(v)
Bc = J.subs(at).inv()
assert Bc*J.subs(at)==S.eye(len(v))
eta = max(abs(q) for q in Bc*F.subs(at))
# J varies affinely; each derivative of Bc*J is a constant rational matrix.
D = [Bc*J.diff(t) for t in v]
q = eps*max(sum(abs(dj[i,j]) for dj in D for j in range(len(v)))
            for i in range(len(v)))
assert eta < eps/100
assert q < R(1,100)
assert eta+q*eps < eps

# For a quadratic polynomial g and any h with ||h||_infinity <= eps,
# g(c+h) >= g(c)-eps*sum|grad g(c)|-(eps^2/2)*sum|Hessian g|.
def lower(g):
    g=S.sympify(g)
    assert S.Poly(g,*v).total_degree()<=2
    return g.subs(at)-eps*sum(abs(S.diff(g,t).subs(at)) for t in v)-eps**2/2*sum(abs(S.diff(g,t,u)) for t in v for u in v)

def corner(a,b,c):
    return (b[0]-a[0])*(c[1]-b[1])-(b[1]-a[1])*(c[0]-b[0])

bounds=[lower(corner(a,b,c)) for poly in cells for a,b,c in zip(poly,poly[1:]+poly[:1],poly[2:]+poly[:2])]
assert min(bounds)>R(1,100)
for g in [x,1-x,y,1-y,z,1-z,r,s-r,1-s,o-z/2,1-z/2-o,dPO,dOQ,dRO,dST]:
    assert lower(g)>0
print('PASS: rational Banach certificate, eta < eps/100, q < 1/100; all 16 corner determinants > 1/100.')
print('All four areas and all four perimeters agree at the exact root.')

# At the exact root, the implicit derivative is close to this rational vector.
# Since b(v) = -Bc F_mu(v) is quadratic, bound its change throughout the box.
b = -Bc*Fmu
w = b.subs(at)
b_err = max(eps*sum(abs(S.diff(bi,t).subs(at)) for t in v) +
            eps**2/2*sum(abs(S.diff(bi,t,u)) for t in v for u in v) for bi in b)
w_inf = max(abs(t) for t in w)
err = (q*w_inf+b_err)/(1-q)
grad = S.Matrix([pA]).jacobian(v)
p_derivative = (grad*w)[0]
p_err = err*sum(abs(t) for t in grad)
assert p_derivative+p_err < -R(3,4)
print('PASS: equilateral p_mu < -3/4 at the exact root')
