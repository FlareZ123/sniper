#!/usr/bin/env python3
"""Exact diagnostic for the half-boundary index. No floating point."""
import sympy as s
from functools import lru_cache
from math import isqrt
x,y,z,u=s.symbols('x y z u')
g=x*x*(1-y)**2-16*(1-x)*y

@lru_cache(None)
def chain(m):
    if m==1: return g
    a=m//2
    return s.resultant(chain(a).subs(y,z),chain(m-a).subs(x,z),z).expand()

def ri(f):
    r=i=0
    for (k,),a in s.Poly(f.expand(),u).terms():
        ar,ai=a.as_real_imag()
        r+=ar*u**k
        i+=ai*u**k
    return s.Poly(r,u,domain=s.QQ),s.Poly(i,u,domain=s.QQ)

def variations(a):
    a=[v for v in a if v]
    return sum(int(bool(v*w<0)) for v,w in zip(a,a[1:]))

def cauchy_index(p,q):
    # Signed local-pole convention: simple poles contribute sign(q/p').
    q=q.rem(p)
    seq=[p]
    if q: seq.append(q)
    while q:
        r=-p.rem(q)
        if not r: break
        seq.append(r)
        p,q=q,r
    return variations([p.eval(0) for p in seq])-variations([p.LC() for p in seq])

def chi(a):
    assert a%2
    return 1 if a%4==1 else -1

def arithmetic(m):
    N=1<<(m+2)
    S=J=B=0
    for t in range(1,isqrt(N-1)+1,2):
        div=s.divisors(N-t*t)
        S+=len(div)
        for a in div:
            if a*a<N-t*t:
                sg=chi(t)*chi(a)
                J+=sg
                B+=sg==-1
    return S,J,B

for m in range(1,5):
    f=chain(m);d=1<<m
    assert s.degree(f,x)==s.degree(f,y)==d
    assert s.Poly(f,x).LC()==s.expand((1-y)**d)
    assert s.Poly(f,y).LC()==x**d
    assert s.expand(f-f.subs({x:1-y,y:1-x},simultaneous=True))==0
    c=s.Rational(1,2)+s.I*u
    p,im=ri(f.subs(y,x).subs(x,c))
    q,iq=ri((s.diff(f,x)-s.diff(f,y)).subs(y,x).subs(x,c))
    assert not im and not iq and p.degree()==2*d
    assert p.count_roots(0,s.oo)==arithmetic(m)[0]//2
    assert s.gcd(p,q).count_roots(0,s.oo)==0
    E,O=ri(f.subs(y,1-x).subs(x,c))
    assert E.degree()==2*d and s.gcd(E,O).count_roots(0,s.oo)==0
    assert E.eval(0)!=0
    J=cauchy_index(p,q);K=cauchy_index(E,O);r=d+K
    S,Ja,B=arithmetic(m);S2=arithmetic(2*m)[0]
    assert J==Ja
    assert (J-r)%2==0 and (S2-S)%4==0
    assert ((J-r)//2-(S2-S)//4)%2==0
    if m%2==0:
        assert r%4==1 and S2%8==2+4*(B%2)
        P=chain(m//2).subs(y,s.Rational(1,2))
        A=f.subs(y,1-x)
        rat=s.cancel(A/P)
        # Exact square in Q(x), including scalar.
        num,den=s.fraction(rat)
        for part in (num,den):
            content,factors=s.factor_list(part,x)
            assert all(e%2==0 for _,e in factors)
            assert s.sqrt(content).is_Rational
    print(f"half-index {m}: J={J}, K={K}, right={r}, degree={(J-r)//2}, birth={(S2-S)//4}",flush=True)

@lru_cache(None)
def center(l):
    if l==0:return 2*x-1
    return s.resultant(g,center(l-1).subs(x,y),y).expand()

for l in range(1,6):
    P=s.Poly(center(l),x)
    assert P.degree()==1<<l
    assert P.count_roots(-s.oo,0)==1
    assert P.count_roots(0,s.Rational(1,2))==0
    assert P.count_roots(s.Rational(1,2),1)==1
    assert P.count_roots(1,s.oo)==0
    assert P.eval(0)!=0 and P.eval(1)!=0 and P.eval(s.Rational(1,2))!=0
    assert s.gcd(P,P.diff()).degree()==0
    print(f"center preimage {l}: exactly one negative and one in (1/2,1)",flush=True)
print("HALF-BOUNDARY EXACT POLYNOMIAL TESTS PASS")
