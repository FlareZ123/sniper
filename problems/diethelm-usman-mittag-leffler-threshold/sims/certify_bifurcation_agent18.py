#!/usr/bin/env python3
"""Directed rounding and exact rational certificate for threshold transversality."""
from fractions import Fraction as Q
from math import comb, lcm
import ctypes as C
from certify_agent18 import (P,D,N,Raw,R,UP,DOWN,bind,init,clear,setstr,div,exact,reciprocal_gamma_bounds,halves)
from functools import lru_cache

A=Q('1.5991152063230130193'); B=Q('1.5991152063230130194')
psi=bind('digamma',[R,R,C.c_int])
@lru_cache(None)
def psibounds(x):
    assert x>2
    u,v,lo,hi=(Raw() for _ in range(4))
    for r in (u,v,lo,hi): init(C.byref(r),P)
    try:
        assert max(x.numerator.bit_length(),x.denominator.bit_length())<P
        assert setstr(C.byref(u),str(x.numerator).encode(),10,0)==0
        assert setstr(C.byref(v),str(x.denominator).encode(),10,0)==0
        div(C.byref(lo),C.byref(u),C.byref(v),DOWN)
        div(C.byref(hi),C.byref(u),C.byref(v),UP)
        assert 2<=exact(lo)<=x<=exact(hi)
        psi(C.byref(lo),C.byref(lo),DOWN)
        psi(C.byref(hi),C.byref(hi),UP)
        a,b=exact(lo),exact(hi)
        assert 0<a<=b
        return a,b
    finally:
        for r in (u,v,lo,hi): clear(C.byref(r))

@lru_cache(None)
def cb(k):
    return reciprocal_gamma_bounds(B*k+2)[0],reciprocal_gamma_bounds(A*k+2)[1]

def lower(k):
    a,b=cb(k)
    return a if k%2==0 else -b

def certify_exterior(left,right,target):
    # Odd-degree lower truncation uniformly in the parameter interval.
    assert N%2==1 and A*(N+1)+2>32
    c=[lower(k)*D//1 for k in range(N+1)]
    p=[sum(c[k]*comb(k,j)*left**(k-j)*(right-left)**j
           for k in range(j,N+1)) for j in range(N+1)]
    bc=[sum(p[j]*Q(comb(i,j),comb(N,j)) for j in range(i+1))
        for i in range(N+1)]
    S=lcm(*(x.denominator for x in bc))
    vals=[int(x*S) for x in bc]; S*=D
    stack=[(vals,S,0)]; nleaf=depth=0; bound=None
    while stack:
        v,s,d=stack.pop(); low=Q(min(v),s)
        if low>target:
            nleaf+=1; depth=max(depth,d)
            bound=low if bound is None else min(low,bound)
        else:
            assert d<45, ('exterior failed',left,right,d)
            v1,v2=halves(v)
            stack.extend([(v1,s<<N,d+1),(v2,s<<N,d+1)])
    print('exterior',left,right,'leaves',nleaf,'depth',depth,
          'lower bound floor in 1e-16 units',bound*10**16//1)

def derivative_box(left,right,which):
    assert 0<left<=right<=32
    lo=hi=Q(0); K=50
    for k in range(1,K):
        c,d=cb(k)
        if which=='alpha':
            z0=psibounds(A*k+2)[0]; z1=psibounds(B*k+2)[1]
            l=k*z0*c*left**k; u=k*z1*d*right**k
            sign=(-1)**(k+1)
        elif which=='x':
            l=k*c*left**(k-1); u=k*d*right**(k-1)
            sign=(-1)**k
        elif which=='xx':
            if k<2: continue
            l=k*(k-1)*c*left**(k-2)
            u=k*(k-1)*d*right**(k-2)
            sign=(-1)**k
        else: raise ValueError(which)
        lo+=l if sign==1 else -u; hi+=u if sign==1 else -l
    # Ratio of omitted-term majorants <= ((k+1)/(k-1))*right/(A*k+2).
    # In the alpha case use k*(B*k+2)*c_k(A)*right**k.
    assert Q(K+1,K-1)*right/(A*K+2)<Q(1,2)
    g=cb(K)[1]
    if which=='alpha': t=K*(B*K+2)*g*right**K
    elif which=='x': t=K*g*right**(K-1)
    else: t=K*(K-1)*g*right**(K-2)
    return lo-2*t,hi+2*t

def main():
    x0=Q('14.00869'); x1=Q('14.00871')
    certify_exterior(Q(0),x0,Q(1,10**14))
    certify_exterior(x1,Q(32),Q(1,10**14))
    aa=derivative_box(x0,x1,'alpha'); xx=derivative_box(x0,x1,'xx')
    assert aa[0]>Q(-35,100) and aa[1]<Q(-32,100)
    assert xx[0]>Q(15,10000) and xx[1]<Q(19,10000)
    xlo=Q('14.00869902555538'); xhi=Q('14.008699025555385')
    for t,sgn in [(xlo,-1),(xhi,1)]:
        a=derivative_box(t,t,'x')
        assert (a[1]<0 if sgn==-1 else a[0]>0)
    a0,a1=derivative_box(xlo,xhi,'alpha')
    b0,b1=derivative_box(xlo,xhi,'xx')
    assert a0>Q('-0.338013872591') and a1<Q('-0.338013872589')
    assert b0>Q('0.00159542825673') and b1<Q('0.00159542825675')
    assert Q('20.5846563176')**2 < -2*a1/b1 <= -2*a0/b0 < Q('20.5846563180')**2
    print('PASS: unique double zero, x bracket',xlo,xhi,
          'square-root coefficient in (20.5846563176,20.5846563180)')

if __name__=='__main__': main()
