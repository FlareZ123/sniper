#!/usr/bin/env python3
"""Exact symbolic checks for the Agent 5 analytic-divisor and mixed 3+5 theorem.
Requires SymPy. All equalities are rational/polynomial; no numeric sampling.
The analytic continuation, index and convexity arguments are in the manuscript.
"""
import sympy as S

z, y = S.symbols('z y')
R = 1+z*y

def zero(expr):
    assert S.simplify(S.factor(expr)) == 0, expr

def P(f,k):
    return -R*S.diff(f,y)-S.Rational(k,2)*z*f

def Q(f,k):
    return -R*S.diff(f,z)+S.Rational(k,2)*y*f

def fields(g):
    return (-S.sqrt(R)*S.diff(g,y),
            S.sqrt(R)*(R*S.diff(g,z,y)-y*S.diff(g,y)),
            R**S.Rational(3,2)*S.diff(g,z,2),
            S.sqrt(R)*(R*S.diff(g,y,2)+2*z*S.diff(g,y)))

# Unit-lift frame and the affine curvature fields.
g=S.Function('g')(z,y)
G=g/S.sqrt(R)
p,v,u,w=fields(g)
zero(P(G,1)-p)
zero(Q(p,3)-v)
zero(Q(Q(G,1),-1)-u)
zero(P(p,3)-w)
E=S.Function('E')(z,y)
zero(Q(Q(E,0),-2)-(R**2*S.diff(E,z,2)+2*R*y*S.diff(E,z)))
zero(P(P(E,0),2)-(R**2*S.diff(E,y,2)+2*R*z*S.diff(E,y)))

# Polynomial numerator of p for any N of affine bidegree at most (3,2).
N0,N1,N2=(S.Function(f'N{i}')(z) for i in range(3))
N=N0+N1*y+N2*y**2
zero(R**3*S.diff(N/R**2,y)-((N1-2*z*N0)+(2*N2-z*N1)*y))

# Squared critical component: p and w factor as H L D and H D^2.
a,b,h=(S.Function(k)(z) for k in ('a','b','h'))
L=a+b*y; D=b-z*a
g=h*L**2/R**2
p,v,u,w=fields(g)
zero(p+2*h*L*D/R**S.Rational(5,2))
zero(w-2*h*D**2/R**S.Rational(5,2))

# Case d=1: H=z, D double at z=0, strict positive curvature contradicted.
a0,a1,h0=S.symbols('a0 a1 h0', nonzero=True)
g=h0*z*(a0+a1*z+a0*z*y)**2/R**2
p,v,u,w=(S.factor(f.subs(y,0)) for f in fields(g))
zero(S.limit(p/z**3,z,0)-2*h0*a0*a1)
zero(S.limit(v/z**2,z,0)+6*h0*a0*a1)
zero(u.subs(z,0)-4*h0*a0*a1)
zero(S.limit(w/z**5,z,0)-2*h0*a1**2)
J=S.cancel((v*v-u*w)/(4*p*u))
zero(J.subs(z,0))
zero(S.diff(J,z).subs(z,0)-S.Rational(9,8))

# Case d=0: H=z^2 D, the second double root.
a,b,h0=S.symbols('a b h0', nonzero=True)
D=b-a*z; L=a+b*y
g=h0*z**2*D*L**2/R**2
p,v,u,w=(S.factor(f.subs(y,0)) for f in fields(g))
J=S.cancel((v*v-u*w)/(4*p*u))
zero(J.subs(z,0)+3*b/(4*a))
zero(S.diff(J,z).subs(z,0)-S.Rational(3,4))
zero(S.diff(S.cancel(v/u),z).subs(z,0)-2*b/a)

# No real critical component: C=z^3, L=1+Bz+Cy+Dzy.
B,C,D=S.symbols('B C D')
L=1+B*z+C*y+D*z*y
g=z**2*(-(D+1)-B*z-2*D*z*y+C*z*y**2)/(2*R**2)
zero(R**3*S.diff(g,y)-z**3*L)
p,v,u,w=fields(g)
zero(-w/(4*p)-((C+D*z)*R/(4*L)-z/4))
J=S.cancel(((v*v-u*w)/(4*p*u)).subs(y,0))
zero(J.subs(z,0)-C/4)
zero(S.diff(J,z).subs(z,0)-(9/(4*(D+1))+(D-1-B*C)/4))
# v^2/(p*u) is divisible by z (so its y-jet at z=0 vanishes).
# Avoid branch algebra by using rational field ratios explicitly.
pbar=-S.diff(g,y)
vbar=R*S.diff(g,z,y)-y*S.diff(g,y)
ubar=R*S.diff(g,z,2)
zero(S.cancel(vbar**2/(4*pbar*ubar)).subs(z,0))
zero(S.diff((C+D*z)*R/(4*L)-z/4,y).subs({z:0,y:0})+C*C/4)
zero((3-D)/4-9/(4*(D+1))+((D-1)**2+5)/(4*(D+1)))

# Critical divisor L=0: exact derivatives and indicial polynomial.
A=1+B*z; B0=C+D*z; den=B0-z*A; K=C*(D+1)+(3*B*C+D**2-2*D)*z
crit=-A/B0
gyy=S.factor(S.diff(g,y,2).subs(y,crit))
gzy=S.factor(S.diff(g,z,y).subs(y,crit))
gzz=S.factor(S.diff(g,z,2).subs(y,crit))
zero(gyy-z**3*B0**4/den**3)
zero(gzy-z**3*(B*C-D)*B0**2/den**3)
zero(gzz+B0**2*K/den**3)
for k in (0,1):
    ind=(1-4*k*k)*z**3*(B*C-D)**2+(1+4*k)*B0**2*K
    zero(((1-4*k*k)*gzy**2-(1+4*k)*gzz*gyy)*den**6-z**3*B0**4*ind)
    zero(ind.subs(z,0)-(1+4*k)*C**3*(D+1))
    zero(ind.subs(C,0)-D**2*z**3*((1-4*k*k)+(1+4*k)*(D**2-2*D)))

# Regular singular residue has analytic diagonalization with exponents 0,1,1,2.
q=S.symbols('q',nonzero=True)
R0=S.Matrix([[0,0,1/q,0],[0,1,0,1/q],[0,0,1,0],[0,0,0,2]])
S0=S.Matrix([[1,0,1/q,0],[0,1,0,1/q],[0,0,1,0],[0,0,0,1]])
assert R0*S0==S0*S.diag(0,1,1,2)
assert S0.det()==1
print('PASS: frame, field and numerator identities; both squared-component jets; triple-root jets; two indicial identities; residue diagonalization.')
