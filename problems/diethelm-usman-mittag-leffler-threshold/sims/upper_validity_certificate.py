#!/usr/bin/env python3
"""Exact parameter-cell certificate for the validity intervals of both ML upper bounds.
Uses threshold_tangent_certificate.py's directed Gamma/digamma primitives.
Elementary constants and functions are enclosed by rational Taylor series or MPFR.
No sampling or uncertified floating comparisons.
"""
from fractions import Fraction as Q
from math import factorial
from functools import lru_cache
from ctypes import byref
from threshold_tangent_certificate import (Num, R, init, clear, setstr, div, exact,
    fn, trans, coeff, DN, UP, P)

N=30
D=1<<256
S=1<<112

def floorq(x,s=S):return Q(x*s//1,s)
def ceilq(x,s=S):return -floorq(-x,s)
def outward(x,y,s=S):return floorq(x,s),ceilq(y,s)

def atan_small(x):
    z=sum((-1)**k*x**(2*k+1)/(2*k+1) for k in range(90))
    return z,z+x**181/181
p,q=atan_small(Q(1,5));u,v=atan_small(Q(1,239))
PI=outward(16*p-4*v,16*q-4*u)
assert Q('3.14159265358979323846264338327950')<PI[0]<PI[1]<Q('3.14159265358979323846264338327951')
PI2=outward(PI[0]**2,PI[1]**2)

def cosine(x):
    assert 0<=x<Q(2,5)
    z=sum((-1)**k*x**(2*k)/factorial(2*k) for k in range(16))
    return z,z+x**32/factorial(32)

def sine(x):
    assert 0<=x<Q(2,5)
    z=sum((-1)**k*x**(2*k+1)/factorial(2*k+1) for k in range(16))
    return z,z+x**33/factorial(33)

@lru_cache(None)
def monotone_mpfr(name,x,mode):
    # First replace x by a one-sided dyadic of bounded numerator size.
    x=floorq(x) if mode==DN else ceilq(x)
    assert 0<x and mode in (DN,UP)
    f=fn(name,[R,R,__import__('ctypes').c_int])
    u,v,z=Num(),Num(),Num()
    for t in (u,v,z):init(byref(t),P)
    try:
        assert max(x.numerator.bit_length(),x.denominator.bit_length())<P
        assert setstr(byref(u),str(x.numerator).encode(),10,0)==0
        assert setstr(byref(v),str(x.denominator).encode(),10,0)==0
        div(byref(z),byref(u),byref(v),mode)
        q=exact(z)
        assert (q<=x if mode==DN else x<=q)
        f(byref(z),byref(z),mode)
        return exact(z)
    finally:
        for t in (u,v,z):clear(byref(t))

def logpair(l,h):
    assert l>1
    return outward(monotone_mpfr('log',l,DN),monotone_mpfr('log',h,UP))
def exppair(l,h):
    assert l>0
    return outward(monotone_mpfr('exp',l,DN),monotone_mpfr('exp',h,UP))

def times(x,y):
    z=[a*b for a in x for b in y]
    return min(z),max(z)

def upper_x(a,b):
    th=outward(PI[0]/b,PI[1]/a)
    de=outward(PI[0]*(1/b-Q(1,2)),PI[1]*(1/a-Q(1,2)))
    w=outward(cosine(de[1])[0],cosine(de[0])[1])
    c=outward(sine(de[0])[0],sine(de[1])[1])
    assert w[0]>Q(92,100) and c[1]<Q(2,5)
    base=outward(2*th[0]/w[1],2*th[1]/w[0])
    lg=logpair(*base)
    xx=exppair(a*lg[0],b*lg[1])
    # log U derivative = log(2 theta / sin theta)-1+theta cot theta.
    h=outward(lg[0]-1-th[1]*c[1]/w[0],lg[1]-1-th[0]*c[0]/w[1])
    xp=outward(*times(xx,h))
    # L(a) = ((theta+pi/2)/sin theta)^a, only needed on left.
    lbase=outward((th[0]+PI[0]/2)/w[1],(th[1]+PI[1]/2)/w[0])
    ll=logpair(*lbase)
    L=exppair(a*ll[0],b*ll[1])
    return xx,xp,L

@lru_cache(None)
def cdy(a,b,k,deriv):
    lo,hi=coeff(a,b,k)
    if deriv=='a':
        lo*=k*trans('psi',a*k+2,DN)
        hi*=k*trans('psi',b*k+2,UP)
    elif deriv=='x':lo*=k;hi*=k
    return outward(lo,hi,D)

def fbound(a,b,x,y,deriv=''):
    assert Q(1599,1000)<=a<=b<=2 and 1<x<=y<11
    assert Q(N+2,N+1)**2*y/(a*(N+1)+2)<Q(1,4)
    x,y=outward(x,y)
    # Outward fixed-point Horner evaluation (integer arithmetic).
    xl,xh=int(x*S),int(y*S)
    lo=hi=0
    for k in range(N,0 if deriv else -1,-1):
        lowprod=lo*(xl if lo>=0 else xh)
        highprod=hi*(xh if hi>=0 else xl)
        lo,hi=lowprod//S,-((-highprod)//S)
        l,h=cdy(a,b,k,deriv)
        l,h=int(l*D),int(h*D)
        if k%2==(1 if deriv=='a' else 0):lo+=l;hi+=h
        else:lo-=h;hi-=l
    if deriv=='a':
        lowprod=lo*(xl if lo>=0 else xh)
        highprod=hi*(xh if hi>=0 else xl)
        lo,hi=lowprod//S,-((-highprod)//S)
    lo,hi=Q(lo,D),Q(hi,D)
    tail=Q(16,3)*(N+1)**2*y**(N+1)*coeff(a,b,N+1)[1]
    return outward(lo-tail,hi+tail)

def cells(a,b,mode):
    stack=[(a,b,0)];n=depth=0
    while stack:
        l,h,d=stack.pop()
        u,up,L=upper_x(l,h)
        ok=(Q(9)<u[0]<=u[1]<11)
        if ok:
            for x,xp in ([( (Q(47,5),Q(47,5)),(Q(0),Q(0))) ] if mode=='gap' else [(PI2,(Q(0),Q(0))),(u,up)]):
                f=fbound(l,h,*x)
                if mode in ('left','gap'):ok &= f[0]>0
                elif mode=='negative':ok &= f[1]<0
                if mode in ('left','cross','gap'):
                    fx=fbound(l,h,*x,'x')
                    # q' multiplied by a positive factor has sign of
                    # (1+b_damp*t)F + a*x*F_x. Here t<5, b_damp<.4.
                    ok &= fx[1]<0 and 3*max(Q(0),f[1])+l*x[0]*fx[1]<0
                    # Both evaluation points in first negative lobe.
                    ok &= L[1]<Q(89,10) if mode=='gap' else L[1]<PI2[0] and L[1]<u[0]
                if mode in ('cross','right'):
                    fa=fbound(l,h,*x,'a')
                    fx=fbound(l,h,*x,'x') if mode=='right' else fx
                    z=times(xp,fx)
                    if mode=='cross':ok &= fa[1]+z[1]<0
                    else:ok &= fa[0]+z[0]>0
        if ok:n+=1;depth=max(depth,d)
        else:
            assert d<20,(mode,l,h,d)
            m=(l+h)/2
            stack.extend([(m,h,d+1),(l,m,d+1)])
    print(mode,'complete parameter cover',a,b,'cells',n,'depth',depth,flush=True)

def point_sign(a,xkind,sgn):
    x=PI2 if xkind=='pi2' else upper_x(a,a)[0]
    l,h=fbound(a,a,*x)
    assert (l>0 if sgn>0 else h<0),(a,xkind,l,h)
    print(xkind,'point sign',a,sgn,flush=True)

def main():
    assert Q(5)**1599>Q(11)**1000  # t<5, and t_R>2pi>6
    assert Q(22,7)*(Q(1000,1599)-Q(1,2))<Q(2,5)
    cells(Q(1599,1000),Q(9,5),'gap')
    cells(Q(1599,1000),Q(17,10),'left')
    cells(Q(17,10),Q(43,25),'cross')
    cells(Q(43,25),Q(49,25),'negative')
    cells(Q(49,25),Q(2),'right')
    point_sign(Q('1.7069995690296112'),'pi2',1)
    point_sign(Q('1.7069995690296113'),'pi2',-1)
    point_sign(Q('1.7101955914183040'),'U',1)
    point_sign(Q('1.7101955914183041'),'U',-1)
    print('PASS: unique upper-bound validity cutoffs and strict inequalities')
if __name__=='__main__':main()
