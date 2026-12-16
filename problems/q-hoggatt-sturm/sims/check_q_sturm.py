#!/usr/bin/env python3
"""Exact rational diagnostics for all-positive-q Hoggatt Sturm/mesh theorem.
No numerical roots are used; finite diagnostics are not the all-parameter proof.
"""
from fractions import Fraction as F
from math import prod
from functools import lru_cache
import sympy as sp
x=sp.Symbol('x')

@lru_cache(None)
def pcoeff(N,q):
    a=[F(1)]
    for i in range(1,N+1):
        b=[F(0)]*(len(a)+1)
        for k,c in enumerate(a): b[k]+=c; b[k+1]+=c*q**i
        a=b
    return tuple(a)

def raw(N,m,q):
    a=pcoeff(N,q)
    return [prod(a[k:k+m]) for k in range(N-m+2)]

def integer_poly(a):
    p=sp.Poly.from_list(list(reversed(a)),x,domain=sp.QQ)
    return p.clear_denoms(convert=True)[1].primitive()[1]

def strictly_interlaces(g,f):
    """For f degree one higher than g, certify strict interlacing by signed remainders."""
    assert f.degree()==g.degree()+1 and f.LC()>0 and g.LC()>0
    while g.degree()>0:
        h=(-f.prem(g)).primitive()[1]
        assert h.degree()==g.degree()-1 and h.LC()>0, (f,g,h)
        f,g=g,h
    assert g.LC()>0

def mesh(a,R):
    d=len(a)-1
    if d<2: return
    scale=[c*R**(k-d) for k,c in enumerate(a)]
    # Equal-leading f and f(R x)/R^d; strict alternate-left iff their difference
    # strictly interlaces the latter. Positive leading of difference is automatic.
    strictly_interlaces(integer_poly([c-b for c,b in zip(a,scale)]),integer_poly(scale))

def macmahon(k,l,m,q):
    if q==1:
        return prod(F(i+j+m-1,i+j-1) for i in range(1,k+1) for j in range(1,l+1))
    return prod((1-q**(i+j+m-1))/(1-q**(i+j-1)) for i in range(1,k+1) for j in range(1,l+1))

def test():
    interlace_count=mesh_count=identity_count=mac_count=0
    qs=[F(1,5),F(1,2),F(2,3),F(100,101),F(1),F(101,100),F(6,5),F(2),F(3),F(7)]
    for q in qs:
        Q=max(q,1/q)
        for m in range(2,9):
            prev=None
            for n in range(1,13):
                N=n+m-2
                a=raw(N,m,q)
                # Shifted coefficient product exactly equals scaled original q-Hoggatt polynomial.
                for k,c in enumerate(a):
                    assert c/a[0]*q**(-k*m*(m-1)//2)==q**(m*k*(k+1)//2)*macmahon(k,n-1-k,m,q)
                    mac_count+=1
                p=integer_poly(a)
                assert p.degree()==n-1 and all(c>0 for c in a)
                if prev is not None:
                    strictly_interlaces(prev,p); interlace_count+=1
                if q!=1 and n>=3:
                    mesh(a,Q**m); mesh_count+=1
                # D_q(P_{N+1} * F_{N,m-1}) = q [N+1]_q F_{N,m}(q t)
                p0=pcoeff(N+1,q); b=raw(N,m-1,q)
                g=[u*v for u,v in zip(p0,b)]
                qint=lambda j: j if q==1 else (q**j-1)/(q-1)
                assert [qint(k+1)*g[k+1] for k in range(len(g)-1)]==[qint(N+1)*q**(k+1)*c for k,c in enumerate(a)]
                identity_count+=1
                prev=p
        print('q=',q,'passed',flush=True)
    print('MacMahon coefficients:',mac_count,'q-derivative identities:',identity_count,'strict interlacing pairs:',interlace_count,'strict Q^m mesh certificates:',mesh_count)
if __name__=='__main__':test()
