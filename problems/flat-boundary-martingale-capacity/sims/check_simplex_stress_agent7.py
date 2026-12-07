#!/usr/bin/env python3
"""Exact polynomial checks for the A7 simplex-stress tensor argument.
These are algebra diagnostics, not a proof of the analytic inverse estimates.
Requires SymPy. Python 3, deterministic seed 20261207.
"""
import itertools
import math
import random
import sympy as sp

rng = random.Random(20261207)

def moment(poly, xs, facet=None):
    p = sp.Poly(sp.expand(poly), *xs)
    d = len(xs)
    dim = d-1 if facet is None else d-2
    ans = 0
    for powers, coef in p.terms():
        if facet is not None and powers[facet]:
            continue
        ans += coef * sp.Rational(math.factorial(dim)*math.prod(math.factorial(k) for k in powers), math.factorial(dim+sum(powers)))
    return sp.expand(ans)

def D(g,xs,i,j):
    return sp.diff(g,xs[i])-sp.diff(g,xs[j])

def D2(g,xs,i,j):
    return D(D(g,xs,i,j),xs,i,j)

def random_poly(xs, count=7, degree=3):
    ans=0
    for _ in range(count):
        indices=[rng.randrange(len(xs)) for _ in range(rng.randrange(degree+1))]
        ans += rng.randrange(-4,5)*math.prod(xs[i] for i in indices)
    return sp.expand(ans)

checks=0
for d in range(2,6):
    xs=sp.symbols('x:'+str(d)); n=d-1
    pairs=list(itertools.combinations(range(d),2))
    for _ in range(5):
        g=random_poly(xs); b=random_poly(xs)
        for i,j in pairs:
            h=xs[i]*xs[j]*b
            lhs=moment(h*D2(g,xs,i,j),xs)
            rhs=moment(g*D2(h,xs,i,j),xs)+n*(moment(g*xs[j]*b,xs,i)+moment(g*xs[i]*b,xs,j))
            assert lhs==rhs,(d,i,j,lhs,rhs)
            checks+=1
        f=random_poly(xs,degree=4)
        Lf=sum(D2(xs[i]**2*xs[j]**2*D2(f,xs,i,j),xs,i,j) for i,j in pairs)
        lhs=moment(g*Lf,xs)
        rhs=moment(sum(xs[i]**2*xs[j]**2*D2(f,xs,i,j)*D2(g,xs,i,j) for i,j in pairs),xs)
        assert lhs==rhs
        assert moment(Lf,xs)==0
        for x in xs:
            assert moment(x*Lf,xs)==0
        checks+=d+2
    # Explicit flux weights sum to a_i on its facet modulo sum x=1.
    a=sp.symbols('a:'+str(d))
    for i in range(d):
        j0=next(j for j in range(d) if j!=i)
        flux=sum(xs[j]*(a[i]+a[j]-sum(a[k]*xs[k] for k in range(d))) for j in range(d) if i!=j)
        residue=(flux-a[i]).subs(xs[i],0).subs(xs[j0],1-sum(xs[k] for k in range(d) if k not in (i,j0)))
        assert sp.expand(residue)==0
        checks+=1

# Covariance decomposition, including singleton classes.
for p,q in [(1,1),(1,3),(2,2),(2,3)]:
    t=sp.symbols('t')
    u=list(sp.symbols('u:'+str(p-1)));u.append(1-sum(u))
    v=list(sp.symbols('v:'+str(q-1)));v.append(1-sum(v))
    x=sp.Matrix([t*z for z in u]+[(1-t)*z for z in v]); uu=sp.Matrix(u);vv=sp.Matrix(v)
    A=sp.diag(*x)-x*x.T
    e=sp.Matrix(u+[-z for z in v])
    B=sp.diag(t*(sp.diag(*u)-uu*uu.T),(1-t)*(sp.diag(*v)-vv*vv.T))+t*(1-t)*e*e.T
    assert all(sp.expand(z)==0 for z in A-B)
    checks+=len(x)**2

# Rank-one divergence and completed square: two blocks, two coordinates each.
x,y=sp.symbols('x y'); coords=[x,y]
v=sp.Matrix([x*(1-x)+x*y,y*(1-y)-x*y]);w=x**2+y**2+2
b=v.jacobian(coords)*v
d=sp.trace(v.jacobian(coords))
t=(v.T*sp.Matrix([sp.diff(w,z) for z in coords]))[0]
z=sp.symbols('z:4');lam=sp.symbols('lam',positive=True)
V=sp.Matrix([*(v.subs({x:z[0],y:z[1]})),*(v.subs({x:z[2],y:z[3]}))])
W=sum(w.subs({x:z[i],y:z[i+1]}) for i in (0,2));H=W+lam
Dtot=sum(sp.diff(V[i],z[i]) for i in range(4))
Ttot=sum(V[i]*sp.diff(H,z[i]) for i in range(4))
B=V.jacobian(z)*V
A=V*V.T/H
u=sp.Matrix([sum(sp.diff(A[i,j],z[i]) for i in range(4)) for j in range(4)])
for j in range(4):
    assert sp.cancel(u[j]-(V[j]*Dtot/H+B[j]/H-V[j]*Ttot/H**2))==0
    checks+=1
U=sum(V[i]*sp.diff(Dtot,z[i])+sp.diff(B[i],z[i]) for i in range(4))
J=sum(B[i]*sp.diff(H,z[i])+V[i]*sp.diff(Ttot,z[i]) for i in range(4))
P=sum(sp.diff(u[j],z[j]) for j in range(4))+2*Dtot+W
rhs=(Dtot-Ttot/H+H)**2/H+Ttot**2/H**3-lam+2*Ttot/H+U/H-J/H**2
for _ in range(12):
    pt={k:sp.Rational(rng.randrange(1,10),10) for k in z};pt[lam]=sp.Rational(rng.randrange(1,10),5)
    assert sp.cancel(P.subs(pt)-rhs.subs(pt))==0
    checks+=1
print(f'PASS: {checks} exact polynomial/Dirichlet/rational checks')
