#!/usr/bin/env python3
"""Exact regression of all-even-N parity and odd half-boundary factorization."""
from math import isqrt
import sympy as s
from functools import lru_cache


def parity_series(limit):
    T=bytearray((limit+8)//8); R=bytearray(len(T))
    def flip(a,n): a[n//8]^=1<<(n%8)
    for c in range(1,isqrt(2*limit)+1,2):
        for n in range(c*(c+1)//2,limit+1,c):
            flip(T,n)
            if c%8 in (3,5): flip(R,n)
    T=int.from_bytes(T,'little'); R=int.from_bytes(R,'little')
    H=0
    for u in range(1,isqrt(limit)+1):
        H^=T<<(u*u)
        if 2*u*u<=limit: H^=T<<(2*u*u)
    even=int.from_bytes(bytes([0x55])*((limit+8)//8),"little") & ((1<<(limit+1))-1)
    two=int.from_bytes(bytes([0x44])*((limit+8)//8),'little')
    assert (H^R^(T&two))&even==0
    print('All positive even N <=',limit,'pass the parity identity')


def cones(l):
    k=1<<l; N=k*k
    def count(sq):
        return sum((N-sq*u*u)%c==0 and c*c<2*(N-sq*u*u)
            for u in range(1,isqrt((N-1)//sq)+1)
            for c in range(1,isqrt(2*(N-sq*u*u)-1)+1,2))
    return count(1),count(2)


x,y,z,u=s.symbols('x y z u')
g=x*x*(1-y)**2-16*(1-x)*y
@lru_cache(None)
def chain(m):
    if m==1:return g
    a=m//2
    return s.resultant(chain(a).subs(y,z),chain(m-a).subs(x,z),z).expand()

def ri(f):
    re=im=0
    for (k,),a in s.Poly(f.expand(),u).terms():
        ar,ai=a.as_real_imag();re+=ar*u**k;im+=ai*u**k
    return s.Poly(re,u,domain=s.QQ),s.Poly(im,u,domain=s.QQ)

def index(p,q):
    def variation(a):
        a=[v for v in a if v]
        return sum(int(bool(v*w<0)) for v,w in zip(a,a[1:]))
    q=q.rem(p);seq=[p]
    if q:seq.append(q)
    while q:
        r=-p.rem(q)
        if not r:break
        seq.append(r);p,q=q,r
    return variation([p.eval(0) for p in seq])-variation([p.LC() for p in seq])

def right(poly):
    d=s.degree(poly,x)
    E,O=ri(poly.subs(x,s.Rational(1,2)+s.I*u))
    assert E.degree()==d and E.eval(0)!=0 and s.gcd(E,O).count_roots(0,s.oo)==0
    return d//2+index(E,O)

def odd_factor(l):
    A=chain(2*l+1).subs(y,1-x).expand()
    Q=s.resultant(chain(l),y*y+4*y-4,y).expand()
    ratio=s.cancel(A/Q)
    num,den=s.fraction(ratio)
    for part in (num,den):
        c,fs=s.factor_list(part,x)
        assert all(e%2==0 for _,e in fs) and s.sqrt(c).is_Rational
    f,e=cones(l)
    rq=right(Q);ra=right(A)
    assert (rq-1)//2%2==f%2
    assert (ra-1)%4==2*((f+e)%2)==0
    print('l',l,'Q right',rq,'A right',ra,'F,E',f,e,flush=True)

if __name__=='__main__':
    parity_series(1<<18)
    for l in range(1,9):
        f,e=cones(l);assert (f+e)%2==0
        print('cone',l,f,e)
    for l in (1,2):odd_factor(l)
    print('ODD HALF EXACT TESTS PASS')
