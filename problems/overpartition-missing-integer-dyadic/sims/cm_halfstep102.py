#!/usr/bin/env python3
"""Exact CM period polynomial and half-step resultant diagnostic.

Requires SymPy. All polynomial calculations and comparisons are exact.
Run: python cm_halfstep102.py --max-half 2
"""
import argparse
import math
from functools import lru_cache
import sympy as sp

x, y, z, w = sp.symbols('x y z w')
g = x*x*(1-y)**2 - 16*(1-x)*y

@lru_cache(None)
def chain(k):
    if k == 1:
        return sp.Poly(g, x,y).as_expr()
    a=k//2
    return sp.resultant(chain(a).subs(y,z), chain(k-a).subs(x,z), z).expand()

def invariant_to_w(expr):
    p=sp.Poly(expr,x,domain=sp.QQ)
    q=0
    while not p.is_zero:
        d=p.degree()
        assert d%2==0
        k=d//2
        c=p.LC()*(-1)**k
        q += c*w**k
        p -= sp.Poly(c*(x*(1-x))**k,x,domain=sp.QQ)
    return sp.Poly(q,w,domain=sp.QQ)

@lru_cache(None)
def period(n):
    r=sp.Poly(chain(n).subs(y,x),x,domain=sp.QQ).monic()
    assert r.degree()==2**(n+1)
    assert sp.gcd(r,r.diff()).degree()==0
    q=invariant_to_w(r.as_expr()).monic()
    q=sp.exquo(q,sp.Poly(w,w,domain=sp.QQ))
    assert q.degree()==2**n-1
    assert q.TC()==(-16)**(2**n-1)
    return r,q

def tau(n):
    return math.prod(e+1 for e in sp.factorint(n).values())

def S(n):
    return sum(tau((1<<n)-a*a) for a in range(1,math.isqrt((1<<n)-1)+1,2))

def compose_mod(a,b,mod):
    out=sp.Poly(0,mod.gens[0],domain=sp.QQ)
    for c in a.all_coeffs():
        out=(out*b+c).rem(mod)
    return out

def half(m):
    r2,q2=period(2*m)
    r1,q1=period(m)
    L=sp.exquo(r2,r1)
    B=sp.exquo(q2,q1)
    C=chain(m)
    D=C.xreplace({x:y,y:x})
    subs=sp.subresultants(C,D,y)
    A1=next(P for P in subs if sp.degree(P,y)==1)
    A1=sp.Poly(A1,y)
    a=sp.Poly(A1.nth(1),x,domain=sp.QQ).rem(L)
    b=sp.Poly(A1.nth(0),x,domain=sp.QQ).rem(L)
    assert sp.gcd(a,L).degree()==0
    p=(-b*sp.invert(a,L)).rem(L)
    assert p.degree()<L.degree()
    assert compose_mod(L,p,L).is_zero
    assert (compose_mod(p,p,L)-sp.Poly(x,x,domain=sp.QQ)).is_zero
    assert sp.gcd(p-sp.Poly(x,x,domain=sp.QQ),L).degree()==0
    assert sp.gcd(p+sp.Poly(x-1,x,domain=sp.QQ),L).degree()==0
    P=(p*(1-p)).rem(L)
    partner=invariant_to_w(P.as_expr()).rem(B)
    assert compose_mod(B,partner,B).is_zero
    assert (compose_mod(partner,partner,B)-sp.Poly(w,w,domain=sp.QQ)).is_zero
    delta=sp.Poly(w,w,domain=sp.QQ)-partner
    assert sp.gcd(delta,B).degree()==0
    D=sp.resultant(B,delta)
    sign=sp.sign(D)
    expected=(-1)**((S(2*m+2)-S(m+2))//4)
    assert (S(2*m+2)-S(m+2))%4==0
    assert sign==expected
    R2=q2.count_roots(-sp.oo,sp.oo)
    R1=q1.count_roots(-sp.oo,sp.oo)
    assert R2==S(2*m+2)//2 and R1==S(m+2)//2
    print(f'm={m}, half-degree={B.degree()}, R={R1},{R2}, sign={sign}',flush=True)
    if m<=1:
        print('  B=',B.as_expr(),flush=True)
        print('  partner=',partner.as_expr(),flush=True)

if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--max-half',type=int,default=2)
    args=parser.parse_args()
    for m in range(1,args.max_half+1):
        half(m)
