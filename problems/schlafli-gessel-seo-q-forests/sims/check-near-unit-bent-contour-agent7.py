#!/usr/bin/env python3
"""Outward Decimal interval certificate for the bent-contour theorem.
Python decimal exp/ln are correctly rounded in round-half-even; one adjacent
representable number on either side encloses the exact transcendental value.
All interval arithmetic uses directed rounding. No floating point tests.
"""
from decimal import Decimal as D, Context, ROUND_FLOOR, ROUND_CEILING, ROUND_HALF_EVEN
from math import comb, factorial
from functools import lru_cache

LO=Context(prec=48,rounding=ROUND_FLOOR)
HI=Context(prec=48,rounding=ROUND_CEILING)
NE=Context(prec=48,rounding=ROUND_HALF_EVEN)
Z=D(0); O=D(1)
class I:
    __slots__=('l','h')
    def __init__(self,l,h=None):
        if isinstance(l,I): self.l,self.h=l.l,l.h; return
        self.l=D(l); self.h=self.l if h is None else D(h)
        assert self.l<=self.h
    def __add__(a,b):
        b=I(b); return I(LO.add(a.l,b.l),HI.add(a.h,b.h))
    __radd__=__add__
    def __neg__(a): return I(a.h.copy_negate(),a.l.copy_negate())
    def __sub__(a,b): return a+-I(b)
    def __rsub__(a,b): return I(b)+-a
    def __mul__(a,b):
        b=I(b); p=[(x,y) for x in (a.l,a.h) for y in (b.l,b.h)]
        return I(min(LO.multiply(x,y) for x,y in p),max(HI.multiply(x,y) for x,y in p))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=I(b)
        if b.l<=0<=b.h: raise ValueError('zero in denominator')
        return a*I(LO.divide(O,b.h),HI.divide(O,b.l))
    def __rtruediv__(a,b): return I(b)/a
    def sq(a):
        # copy_abs is exact (abs(Decimal) uses the ambient context).
        l=min(a.l.copy_abs(),a.h.copy_abs()) if (a.l>0 or a.h<0) else Z
        h=max(a.l.copy_abs(),a.h.copy_abs())
        return I(LO.multiply(l,l),HI.multiply(h,h))
    def width(a): return HI.subtract(a.h,a.l)
    def mid(a): return NE.divide(NE.add(a.l,a.h),D(2))
    def split(a):
        m=a.mid(); assert a.l<m<a.h
        return I(a.l,m),I(m,a.h)
    def __repr__(a): return f'[{a.l},{a.h}]'

@lru_cache(maxsize=131072)
def explog_bound(x,which):
    y=NE.exp(x) if which==0 else NE.ln(x)
    return NE.next_minus(y),NE.next_plus(y)
def exp(a):
    a=I(a); return I(explog_bound(a.l,0)[0],explog_bound(a.h,0)[1])
def log(a):
    a=I(a)
    if a.l<=0: raise ValueError('nonpositive logarithm')
    return I(explog_bound(a.l,1)[0],explog_bound(a.h,1)[1])

# Taylor polynomials at interval midpoint, with explicit remainder and
# Lipschitz-1 extension. All arguments have modulus <= 5.
@lru_cache(maxsize=65536)
def trigpoint(m,cosine):
    assert m.copy_abs()<=5
    x=I(m); xx=x.sq(); term=I(1) if cosine else x; val=term
    k0=0 if cosine else 1
    for k in range(1,31):
        term=-term*xx/((2*k+k0)*(2*k+k0-1)); val+=term
    # Taylor theorem, all derivatives bounded by 1. Degree 60 or 61.
    e=I(5**(61+k0))/factorial(61+k0)
    return val+I(e.h.copy_negate(),e.h)
def trig(a,cosine):
    a=I(a); m=a.mid(); r=max(HI.subtract(m,a.l),HI.subtract(a.h,m))
    v=trigpoint(m,cosine)+I(r.copy_negate(),r)
    return I(max(-O,v.l),min(O,v.h))
def sin(a): return trig(a,False)
def cos(a): return trig(a,True)

def atan_small(a):
    assert a.l>=D('-.5') and a.h<=D('.5')
    x2=a.sq(); term=a; val=term
    for k in range(1,36):
        term=-term*x2; val+=term/(2*k+1)
    # Alternating series remainder, bounded uniformly on |a|<=1/2.
    e=(I(1)/(2**73*73)).h
    return val+I(e.copy_negate(),e)
PI=16*atan_small(I(1)/5)-4*atan_small(I(1)/239)
@lru_cache(maxsize=65536)
def atanpoint(x):
    if x<0: return -atanpoint(x.copy_negate())
    a=I(x)
    if x<=D('.5'): return atan_small(a)
    if x<=1: return PI/4+atan_small((a-1)/(a+1))
    return PI/2-atan(I(1)/a)
def atan(a): return I(atanpoint(a.l).l,atanpoint(a.h).h)

A0=I('.68'); Y=I('1.2'); ZR=I('.29','.5'); UR=I('-2','-.68')
COEFF=[I(comb(2*k,k))/(2*k*k) for k in range(1,21)]
def poly(x,der=False):
    y=I(0)
    for k in range(20,0,-1): y=y*x+COEFF[k-1]*(k if der else 1)
    return x*y

def params(z):
    V=I('.825')-I('.225')*z; M=I('.2')+I('.74')*z
    w=z*exp(I(2)); L=log(1+w); R=w/(1+w)
    xi=-4+L+2*R; cutI=4/(1+w); X=exp(xi-M)
    Ccut=cutI-(I('.823')-poly(X))/V
    return V,M,L,R,X,Ccut

def local(h):
    r=I('.6'); sn=sin(h); cs=cos(h)
    D0=1-(1-r.sq())*sn.sq()
    return -I('.5')-log(D0)/(4*h.sq())+atan(r*sn/cs)/(2*h)

def bend(z,u,y,half):
    w=z*exp(-u); L=log(1+w); wA=z*exp(I(2)); LA=log(1+wA); RA=wA/(1+wA)
    if half:
        h=y/2; r=(w-1)/(w+1); sn=sin(h); cs=cos(h)
        D0=1-(1-r.sq())*sn.sq(); theta=h+atan(r*sn/cs)
    else:
        cy=cos(y); sy=sin(y)
        D0=((1-w).sq()+2*w*(1+cy))/(1+w).sq()
        theta=atan(w*sy/(1+w*cy))
    return (u+2).sq()-y.sq()+u*(L-LA)+u*log(D0)/2-2*(u+2)*RA+y*theta

def real_gap(z):
    u=-A0; w=z*exp(-u); L=log(1+w); wA=z*exp(I(2)); LA=log(1+wA); RA=wA/(1+wA)
    return (u+2).sq()+u*(L-LA)-2*(u+2)*RA

def hvalue(z,t,cut=None):
    V,M,LA,RA,X,Ccut=params(z) if cut is None else cut
    w=z*exp(-t); l=1/(1+w); r=w/(1+w)
    d=2*t+log(1+w)-t*r
    return -t.sq()*l+(d-M).sq()/(4*V)+Ccut

def hderiv(z,t,cut):
    V,M,*_=cut; w=z*exp(-t)
    phi2=(2+(2+t)*w)/(1+w).sq()
    psi=2*(1-V)*t+log(1+w)-t*w/(1+w)-M
    return phi2*psi/(2*V)

def cover(name,box,test,scales=None):
    stack=[(box,0)]; n=0; maxdepth=0
    scales=scales or [D(1)]*len(box)
    while stack:
        xs,d=stack.pop()
        try: ok=test(*xs)
        except (ValueError,AssertionError): ok=False
        if ok: n+=1; maxdepth=max(maxdepth,d); continue
        assert d<48,(name,xs,d)
        k=max(range(len(xs)),key=lambda j: NE.multiply(xs[j].width(),scales[j]))
        for child in xs[k].split(): stack.append((xs[:k]+(child,)+xs[k+1:],d+1))
    print(name,n,'maxdepth',maxdepth,flush=True)
    return n

def cut_test(z):
    V,M,LA,RA,X,Ccut=params(z)
    return (0<V.l and V.h<1 and X.h<D('.24') and Ccut.l>D('.01') and
            (A0-poly(X,True)/V).l>D('.01') and
            ((-log(X)/2-poly(X,True))/V).l>D('.1'))

def h_test(z,t):
    cut=params(z)
    if hvalue(z,t,cut).l>D('.005'): return True
    der=hderiv(z,t,cut)
    if der.l>=0: return hvalue(z,I(t.l),cut).l>D('.005')
    if der.h<=0: return hvalue(z,I(t.h),cut).l>D('.005')
    return False

if __name__=='__main__':
    assert (PI.sq()/12).h<D('.823')
    assert (I('.5')*exp(I(2))).h<4
    assert (I('.5')*exp(A0)).h<D('.99')
    assert (sin(I('1.4'))/cos(I('1.4'))).h<6
    assert log(I(199)).h<D('5.3')
    assert (A0*I('5.3')/I('2.8').sq()+I('.5')).h<D('.96')
    # |y| <= 2.8: convexity gives tan(h)<=h*tan(1.4)/1.4,
    # hence -log cos(h)<=tan(1.4)*h^2/(2*1.4).
    assert (A0*6/(8*I('1.4'))+I('.5')).h<D('.96')
    # Local |h|<=.1: -log(1-v)<=v/(1-v), sin h<=h,
    # atan(r tan h)<=r h/(1-h^2/2).
    assert (-I('.5')+I('.64')/(4*(1-I('.64')*I('.1').sq()))+I('.6')/(2*(1-I('.1').sq()/2))).h < D('-.01')
    # Convexity, tail comparison for H at t>=5.
    assert (1-(I('.825')-I('.225')*ZR)).l>0
    assert ((1-(I('.825')-I('.225')*ZR))*5-(I('.2')+I('.74')*ZR)).l>0
    cover('local vertical',(I('.1','.6'),),lambda h: local(h).h<D('-.01'))
    cover('horizontal',(ZR,UR),lambda z,u: bend(z,u,Y,True).h<D('-.01'),[D(5),D(1)])
    cover('right vertical',(ZR,I('1.2','5')),lambda z,y: bend(z,-A0,y,False).h<D('-.01'),[D(5),D(1)])
    cover('right Bregman',(ZR,),lambda z: real_gap(z).h<D('.45'))
    cover('cutoff',(ZR,),cut_test)
    cover('reference comparison',(ZR,I('-2','5')),h_test,[D(8),D(1)])
    print('PASS',flush=True)
