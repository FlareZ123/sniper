#!/usr/bin/env python3
"""Exact rational checks of completed-local embedding dimension for one path.
Proof is in review-generators-agent55.md. This is a finite regression, not
an exhaustive proof. Requires sympy (tested 1.13.1 or later).
"""
from itertools import product
import sympy as sp
from sympy.polys.matrices import DomainMatrix
from sympy import QQ

t, u = sp.symbols('t u')

def poly(x, v=t): return sp.Poly(x, v, domain=QQ)

def vector(p, n): return [p.nth(i) for i in range(n)]

def rank(mat): return DomainMatrix.from_Matrix(mat).convert_to(QQ).rank()

def exact_check(kind, s, p, roots, expected):
    xi = poly(sp.prod((t-v)**e for v,e in roots))
    ell = xi.degree()
    s,p=poly(s),poly(p)
    a,b=poly(0),poly(1)
    pairs=[]
    for i in range(2*ell+1):
        pairs.append(sp.Matrix(vector(a,ell)+vector(b,ell)))
        a,b=(s*a+b).rem(xi),(-p*a).rem(xi)
    # First dependence of 1,u,... in the universal quadratic algebra.
    vmat=sp.Matrix.hstack(*pairs)
    ns=vmat.nullspace()
    d=next(i for i in range(1,2*ell+1) if rank(vmat[:,:i+1])<i+1)
    c=(vmat[:,:d+1].nullspace()[0]); c=c/c[d]
    conductor=poly(sum(c[i]*u**i for i in range(d+1)),u)
    assert conductor.degree()==d and all(v==0 for v in vmat[:,:d+1]*c)
    # Work in A/C^2, which contains the complete cotangent information.
    mod=conductor**2; n=mod.degree(); a,b=poly(0),poly(1); cols=[]
    for i in range(n):
        cols.append(sp.Matrix(vector(a,ell)))
        a,b=(s*a+b).rem(xi),(-p*a).rem(xi)
    dm=sp.Matrix.hstack(*cols)
    assert rank(dm)==ell
    # Since each test is a single connected gluing component, evaluation at
    # one root of the conductor is its unique residue map.
    v=sp.roots(conductor.as_expr(),u)
    assert sum(v.values())==d and all(z.is_Rational for z in v)
    root=next(iter(v))
    cond=dm.col_join(sp.Matrix([[root**i for i in range(n)]]))
    basis=[poly(sum(w[i]*u**i for i in range(n)),u) for w in cond.nullspace()]
    cols2=[]
    for i,f in enumerate(basis):
        for g in basis[i:]:
            cols2.append(sp.Matrix(vector((f*g).rem(mod),n)))
    m2=rank(sp.Matrix.hstack(*cols2)) if cols2 else 0
    edim=len(basis)-m2
    assert edim==expected, (kind, roots, ell, conductor, edim, expected)
    return ell,d,edim

def expected(kind, rs):
    if kind=='ordinary': return len(rs)+1
    p=next((i for i,r in enumerate(rs) if r==1),len(rs))
    return (1 if kind=='tangent' else 2)+len(rs)+p

def racah(kind, rs, loop=1):
    D=sp.Integer(1)
    if kind=='loop':
        roots=[(sp.Integer(0),loop)]+[(sp.Integer(i*i),r) for i,r in enumerate(rs,1)]
    elif kind=='tangent':
        roots=[((sp.Integer(i)+sp.Rational(1,2))**2,r) for i,r in enumerate(rs)]
    else:
        roots=[((sp.Integer(i)-sp.Rational(1,6))**2,r) for i,r in enumerate(rs,1)]
    return 2*t+1-D,t*t-D*t,roots

def qracah(kind, rs, loop=1):
    q=sp.Rational(1,2); D=q if kind=='loop' else sp.Integer(1)
    S=t+1+D/q; h=1+D
    s=(1+q)*S-2*h; p=q*S*S+(q-1)**2*D/q-h*(1+q)*S+h*h
    def tau(x): return x+D/q/x-1-D/q
    if kind=='loop': roots=[(tau(sp.Integer(1)),loop)]+[(tau(q**i),r) for i,r in enumerate(rs,1)]
    elif kind=='tangent': roots=[(tau(q**i),r) for i,r in enumerate(rs)]
    else: roots=[(tau(3*q**i),r) for i,r in enumerate(rs)]
    return s,p,roots

def main():
    tests=[('ordinary',[1],1),('ordinary',[2],1),('ordinary',[3,1,2],1),
           ('ordinary',[2,2,2],1),('tangent',[1],1),('tangent',[2],1),
           ('tangent',[2,3],1),('tangent',[2,1,4],1),('tangent',[1,4,3],1),
           ('loop',[],3),('loop',[1,2],2),('loop',[2,2],2),('loop',[3,1,2],3)]
    for fn in (racah,qracah):
        for kind,rs,loop in tests:
            s,p,roots=fn(kind,rs,loop)
            ell,d,e=exact_check(kind,s,p,roots,expected(kind,rs))
            print(f'{fn.__name__:7s} {kind:8s} {rs!s:12s} loop={loop} ell={ell:2d} conductor={d:2d} cotangent={e:2d}')
    print(f'{len(tests)*2} exact rational checks passed')
if __name__=='__main__': main()
