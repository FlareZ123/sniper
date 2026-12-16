#!/usr/bin/env python3
"""Exact interval certificate for a uniform six-orbit separating potential, a>=5.
No floating point arithmetic occurs in verification. All intervals outward
rounded at scale 2**64. Uses first-order automatic differentiation and
mean-value interval bounds; endpoints where |c-b| changes sign are split.
"""
from math import isqrt
from dataclasses import dataclass

S=1<<64

def ceildiv(n,d):
    assert d>0
    return -((-n)//d)

@dataclass(frozen=True, slots=True)
class I:
    lo:int
    hi:int
    @staticmethod
    def q(n,d=1):
        return I(n*S//d,ceildiv(n*S,d))
    def __add__(a,b):
        b=asI(b);return I(a.lo+b.lo,a.hi+b.hi)
    __radd__=__add__
    def __neg__(a):return I(-a.hi,-a.lo)
    def __sub__(a,b):return a+-asI(b)
    def __rsub__(a,b):return asI(b)+-a
    def __mul__(a,b):
        b=asI(b);v=(a.lo*b.lo,a.lo*b.hi,a.hi*b.lo,a.hi*b.hi)
        return I(min(v)//S,ceildiv(max(v),S))
    __rmul__=__mul__
    def inv(a):
        assert a.lo>0,("nonpositive denominator",a)
        return I(S*S//a.hi,ceildiv(S*S,a.lo))
    def __truediv__(a,b):return a*asI(b).inv()
    def __rtruediv__(a,b):return asI(b)*a.inv()
    def sq(a):
        u,v=a.lo*a.lo,a.hi*a.hi
        m=0 if a.lo<=0<=a.hi else min(u,v)
        return I(m//S,ceildiv(max(u,v),S))
    def sqrt(a):
        assert a.lo>=0,("negative radicand",a)
        x,y=isqrt(a.lo*S),isqrt(a.hi*S)
        return I(x,y+(y*y<a.hi*S))
    def mag(a):return max(abs(a.lo),abs(a.hi))

def asI(a):return a if isinstance(a,I) else I.q(a)
Z,O=I.q(0),I.q(1)

@dataclass(frozen=True, slots=True)
class D:
    v:I
    dc:I=Z
    dt:I=Z
    @staticmethod
    def q(n,d=1):return D(I.q(n,d))
    def __add__(a,b):
        b=asD(b);return D(a.v+b.v,a.dc+b.dc,a.dt+b.dt)
    __radd__=__add__
    def __neg__(a):return D(-a.v,-a.dc,-a.dt)
    def __sub__(a,b):return a+-asD(b)
    def __rsub__(a,b):return asD(b)+-a
    def __mul__(a,b):
        b=asD(b);return D(a.v*b.v,a.dc*b.v+a.v*b.dc,a.dt*b.v+a.v*b.dt)
    __rmul__=__mul__
    def inv(a):
        v=a.v.inv();f=-v.sq();return D(v,f*a.dc,f*a.dt)
    def __truediv__(a,b):return a*asD(b).inv()
    def __rtruediv__(a,b):return asD(b)*a.inv()
    def sq(a):return D(a.v.sq(),2*a.v*a.dc,2*a.v*a.dt)
    def sqrt(a):
        v=a.v.sqrt();f=(2*v).inv();return D(v,f*a.dc,f*a.dt)

def asD(a):return a if isinstance(a,D) else D(asI(a))

# Fixed rational witness. b=0,3/4,3/2,9/4, B=13/4.
BS=(0,3,6,9)
B=13
W0=(54011,19050,113185,51079)
W1=(23593,39999,45669,96078)
assert min(W0+W1)>=0 and max(sum(W0),sum(W1))*4<=10**6

def f(c,t):
    # t=25/a^2, lambda=1/a^2.
    lam=t/25
    C=c.sq()
    gc=c*(1-lam*C/4).sqrt()
    G=gc.sq()
    H=1-lam*C/2
    S0=H.sq()+lam*(1+lam*G)
    disc=S0.sq()-4*lam.sq()*lam*G
    R=disc.sqrt()
    D0=(S0+R)/2
    M=-C/2+(1+lam*G-2*lam.sq()*G/(S0+R))/(D0.sqrt()+H)
    def L(b4):
        b=D.q(b4,4);b2=b.sq();gb=b*(1-lam*b2/4).sqrt()
        Yp=gc+gb;Ym=gc-gb
        if b4==0:
            rp=rm=c*(1+(1-lam)*C/4).sqrt()
        else:
            rp=((C-b2).sq()/4+Yp.sq()).sqrt()
            # Factor at the only nondifferentiable point c=b.
            if c.v.lo>=b.v.hi:absdiff=c-b
            elif c.v.hi<=b.v.lo:absdiff=b-c
            else:raise AssertionError("unsplit cusp")
            rm=absdiff*(c+b)*(D.q(1,4)+((1-lam*(C+b2)/4)/Yp).sq()).sqrt()
        hp=2-lam*(C+b2)/2
        def corr(Y):
            Y2=Y.sq()
            return lam*Y2/((hp.sq()+lam.sq()*Y2).sqrt()+hp)
        return (rp+rm-C-b2+corr(Yp)+corr(Ym))/4
    out=L(B)-M
    for b,w0,w1 in zip(BS,W0,W1):
        w=D.q(w0,10**6)+D.q(w1-w0,10**6)*t
        out=out-w*(L(b)-M)
    return out

def evalbox(c0,c1,t0,t1):
    return f(D(I(c0,c1),O,Z),D(I(t0,t1),Z,O))

def verify():
    target=ceildiv(S,1000)
    cuts=(0,3*S//4,6*S//4,9*S//4,13*S//4,5*S)
    todo=[(c0,c1,0,S,0) for c0,c1 in zip(cuts,cuts[1:])]
    visited=accepted=maxdepth=0;least=1<<200
    while todo:
        c0,c1,t0,t1,depth=todo.pop();visited+=1;maxdepth=max(maxdepth,depth)
        cm=(c0+c1)//2;tm=(t0+t1)//2
        try:
            v=evalbox(c0,c1,t0,t1)
            if v.v.lo>target:
                lower=v.v.lo;dc=dt=0
            else:
                m=evalbox(cm,cm,tm,tm)
                dc=ceildiv(v.dc.mag()*max(cm-c0,c1-cm),S)
                dt=ceildiv(v.dt.mag()*max(tm-t0,t1-tm),S)
                lower=m.v.lo-dc-dt
        except AssertionError as e:
            # Coarse interval may fail to separate a true positive denominator
            # from zero. Split, and prove each subrectangle separately.
            lower=-(1<<200);dc=c1-c0;dt=t1-t0
        if lower>target:
            accepted+=1;least=min(least,lower);continue
        assert depth<50 and c0<cm<c1 and t0<tm<t1,("unresolved box",c0,c1,t0,t1)
        if dc>=dt:
            todo.extend(((c0,cm,t0,t1,depth+1),(cm,c1,t0,t1,depth+1)))
        else:
            todo.extend(((c0,c1,t0,tm,depth+1),(c0,c1,tm,t1,depth+1)))
        if visited%10000==0:print('progress',visited,accepted,len(todo),maxdepth,flush=True)
    print('PASS: all rectangles, exact scaled margin > 1/1000')
    print('visited',visited,'accepted',accepted,'maxdepth',maxdepth,'min_lower_scaled',least,'scale',S)

if __name__=='__main__':verify()
