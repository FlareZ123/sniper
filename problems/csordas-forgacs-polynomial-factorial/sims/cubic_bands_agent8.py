#!/usr/bin/env python3
"""Independent exact certificates for cubic-factorial bands.
No reliance on Agent 2's root-count implementation. All Bessel series
bounds use fractions, and the negative witness is an exact Sturm count.
"""
from fractions import Fraction as Q
from math import factorial, comb
import sympy as sp


def box(x):
    return (Q(x), Q(x))


def add(a,b):
    return (a[0]+b[0], a[1]+b[1])


def neg(a):
    return (-a[1],-a[0])


def sub(a,b):
    return add(a,neg(b))


def mul(a,b):
    v=[x*y for x in a for y in b]
    return (min(v),max(v))


def inv(a):
    assert a[0]*a[1]>0, ('interval contains zero',a)
    return (1/a[1],1/a[0])


def series(t, n=32):
    """B(-t) and t d/dt B(-t), on an entire nonnegative interval."""
    l,h=t
    assert 0<=l<=h
    assert 2*h<=(n+1)*(n+2)
    B=box(0); DB=box(0)
    for k in range(n+1):
        term=(l**k/Q(factorial(k)**2),h**k/Q(factorial(k)**2))
        if k%2: term=neg(term)
        B=add(B,term)
        DB=add(DB,mul(box(k),term))
    # Successive absolute terms and weighted terms have ratio <=1/2
    # beginning at the first omitted term. Uniform in t in [l,h].
    e=2*h**(n+1)/Q(factorial(n+1)**2)
    return add(B,(-e,e)),add(DB,(-(n+1)*e,(n+1)*e))


def gd(t,beta):
    B,DB=series(t)
    R=mul(DB,inv(B))
    G=mul(t,add(R,box(beta)))
    D=sub(sub(add(R,box(beta)),t),mul(R,R))
    return G,D


def cert_positive_level(beta,delta,l,h,pieces=16):
    assert gd(box(l),beta)[0][1]<delta<gd(box(h),beta)[0][0]
    for j in range(pieces):
        t=(l+(h-l)*j/pieces,l+(h-l)*(j+1)/pieces)
        assert gd(t,beta)[1][0]>0,(beta,delta,j)
    print('positive crossing certified',beta,delta,l,h)


def pure_cubic_threshold():
    l=Q('0.35900105826596');h=Q('0.35900105826598')
    assert gd(box(l),1)[1][0]>0
    assert gd(box(h),1)[1][1]<0
    g,_=gd((l,h),1)
    a,b=Q('0.1996306508717'),Q('0.1996306508720')
    assert a<g[0]<=g[1]<b
    print('unique maximizer bracket',str(l),str(h))
    print('threshold bracket',str(a),str(b))


def negative_jensen():
    # p(k)=k^3+2k^2+2, Jensen degree 6.
    x=sp.symbols('x');n=6
    P=sp.Poly(sum(comb(n,k)*(k**3+2*k*k+2)*x**k*sp.Rational(1,factorial(k))
                  for k in range(n+1)),x,domain=sp.QQ)
    _,I=P.clear_denoms(convert=True)
    I=I.primitive()[1]
    assert sp.gcd(I,I.diff()).degree()==0
    S=I.sturm()
    def variations(side):
        signs=[int(sp.sign(q.LC()))*(side**q.degree()) for q in S]
        return sum(a!=b for a,b in zip(signs,signs[1:]))
    vm,vp=variations(-1),variations(1)
    assert vm-vp==4 and I.degree()==6
    print('negative Jensen witness',I.as_expr(), 'Sturm variations',vm,vp)


if __name__=='__main__':
    pure_cubic_threshold()
    cert_positive_level(3,Q(1),Q(2,5),Q(1,2))
    cert_positive_level(3,Q(111,10),Q(29,10),Q(3))
    negative_jensen()
    print('PASS: exact threshold, two separated positive levels, negative gap')
