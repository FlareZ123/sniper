#!/usr/bin/env python3
"""Independent exact continuous certificate for ERZ phase-sampling inequalities.
Uses Fraction endpoints and dyadic sqrt enclosures; exponential bound
exp(z) >= (1+z/256)^256. No float in decisions.
"""
from fractions import Fraction as Q
from math import isqrt

class I:
    def __init__(self,l,h=None):
        if isinstance(l,I):
            assert h is None
            self.l,self.h=l.l,l.h
        else:
            self.l,self.h=Q(l),Q(l if h is None else h)
        assert self.l<=self.h
    def __add__(a,b):
        b=I(b); return I(a.l+b.l,a.h+b.h)
    __radd__=__add__
    def __neg__(a):return I(-a.h,-a.l)
    def __sub__(a,b):return a+-I(b)
    def __rsub__(a,b):return I(b)+-a
    def __mul__(a,b):
        b=I(b); c=[a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h];return I(min(c),max(c))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=I(b); assert b.l*b.h>0
        return a*I(1/b.h,1/b.l)
    def __rtruediv__(a,b):return I(b)/a
    def __pow__(a,n):
        assert isinstance(n,int) and n>=0
        if n==0:return I(1)
        if n%2==0 and a.l<=0<=a.h:return I(0,max(abs(a.l),abs(a.h))**n)
        return I(min(a.l**n,a.h**n),max(a.l**n,a.h**n))
    def sqrt(a):
        assert a.l>=0
        S=1<<48
        def fl(x):return isqrt((x.numerator*S*S)//x.denominator)
        return I(Q(fl(a.l),S),Q(fl(a.h)+1,S))

def mx(*a):
    a=[I(x) for x in a];return I(max(x.l for x in a),max(x.h for x in a))

def exp_lower(z):
    assert z.l>=0
    S=1<<32
    a=(1+z.l/256)*S
    return Q(a.numerator//a.denominator,S)**256

def quantities(v):
    d=(4-3*(1-v**2)**2).sqrt()
    f=3*(1+v)*(d+2*v**2)/((2+d)*(1+7*v**2))
    Y=(1-v)*f; X=v*Y
    B=(1+X)/(1-X)
    E=(1+3*v**4)*d+8*v**3
    P=(1-v**2)*(1+3*v**2)*(d+2*v)/E
    HB=2*Y/(1-X)
    HP=2*(v*(1-3*v**2)*d+(1+v**2)*(1-3*v**2))/E
    SB=(HB**2+12*B/(1+3*v**2)).sqrt()
    SP=(HP**2+12*P/(1+3*v**2)).sqrt()
    G=(1+3*v**2)*(1+3*v**2).sqrt()/(2*I(27).sqrt().sqrt()*(1+v))
    return f,Y,B,P,SB,SP,G

def test(v,kind):
    f,Y,B,P,SB,SP,G=quantities(v)
    if kind==1:
        a=mx(4*v,Q(19,12))
        z=2*a*Y
        if z.l<1:return None
        U=(G*(SP+3/(2*(a-v/2)))*(SB*(2*a+v)+B)/(B**2)).h/exp_lower(z)
        return U if U<Q(7,5) else None
    b=mx(4*(1-v),Q(19,12)*(1-v)/v,Q(83,100)*(1+3*v**2))
    J=3*(1-v)/(2*(b-(1-v)/2))
    U=(G*(v*SP+J)*(v*SB+B*J)/(v*B*(B-P))).h/exp_lower(2*b*v*f)
    return U if U<1 else None

def cover(lo,hi,kind):
    stack=[(Q(lo),Q(hi),0)];out=[]
    while stack:
        l,h,dep=stack.pop(); assert dep<=20
        try:r=test(I(l,h),kind)
        except AssertionError:r=None
        if r is not None:out.append((l,h,r,dep));continue
        m=(l+h)/2;stack.extend([(l,m,dep+1),(m,h,dep+1)])
    out.sort();assert out[0][0]==lo and out[-1][1]==hi
    assert all(a[1]==b[0] for a,b in zip(out,out[1:]))
    u=max(x[2] for x in out); S=10**6
    bound=Q(-((-u.numerator*S)//u.denominator),S)
    print(kind,'leaves',len(out),'depth',max(x[3] for x in out),'upper',bound)
    return len(out)

if __name__=='__main__':
    cover(0,Q(9,20),1);cover(Q(9,20),1,2)
