"""Exact interval proof of the compact inequalities in erz-all-size-rr-agent14.md.
Only integer arithmetic supports the assertions. Printed decimals are diagnostic."""
from math import isqrt
S=10**24

def ceildiv(a,b):
    return -((-a)//b)

class I:
    def __init__(self,l,u=None,raw=False):
        if isinstance(l,I):
            self.l,self.u=l.l,l.u
            return
        self.l=l if raw else l*S
        self.u=(l if u is None else u) if raw else (l if u is None else u)*S
        assert self.l<=self.u
    @classmethod
    def rat(cls,a,b=1):
        return cls((a*S)//b,ceildiv(a*S,b),raw=True)
    def __add__(a,b):
        b=I(b)
        return I(a.l+b.l,a.u+b.u,raw=True)
    __radd__=__add__
    def __neg__(a):
        return I(-a.u,-a.l,raw=True)
    def __sub__(a,b):
        return a+-I(b)
    def __rsub__(a,b):
        return I(b)+-a
    def __mul__(a,b):
        b=I(b)
        z=[a.l*b.l,a.l*b.u,a.u*b.l,a.u*b.u]
        return I(min(z)//S,ceildiv(max(z),S),raw=True)
    __rmul__=__mul__
    def __truediv__(a,b):
        b=I(b)
        assert b.l>0 or b.u<0,(a,b)
        return a*I((S*S)//b.u,ceildiv(S*S,b.l),raw=True)
    def __rtruediv__(a,b):
        return I(b)/a
    def __pow__(a,n):
        assert n>=0
        if n==0:
            return I(1)
        if n==2:
            l=min(a.l*a.l,a.u*a.u) if a.l*a.u>0 else 0
            u=max(a.l*a.l,a.u*a.u)
            return I(l//S,ceildiv(u,S),raw=True)
        return a**2*a**(n-2) if n>=2 else a
    def sqrt(a):
        assert a.l>=0,a
        l=isqrt(a.l*S)
        u=isqrt(a.u*S)
        return I(l,u+(u*u<a.u*S),raw=True)
    def mx(a,b):
        b=I(b)
        return I(max(a.l,b.l),max(a.u,b.u),raw=True)
    def __repr__(a):
        return f'[{a.l/S:.9g},{a.u/S:.9g}]'

def exppoly(z):
    assert z.l>=0
    term=I(1)
    out=term
    for j in range(1,13):
        term=term*z/j
        out+=term
    return out

def params(v):
    v2=v**2
    v3=v2*v
    v4=v2**2
    # d is monotonically increasing, stable at endpoints.
    def d_exact(x):
        x=I(x,x,raw=True)
        return (1+6*x**2-3*x**4).sqrt()
    d=I(d_exact(v.l).l,d_exact(v.u).u,raw=True)
    f=3*(1+v)*(d+2*v2)/((2+d)*(1+7*v2))
    Y=(1-v)*f
    X=v*Y
    B=(1+X)/(1-X)
    E=(1+3*v4)*d+8*v3
    P=(1-v2)*(1+3*v2)*(d+2*v)/E
    HB=2*Y/(1-X)
    HP=2*(v*(1-3*v2)*d+1-2*v2-3*v4)/E
    SB=(HB**2+12*B/(1+3*v2)).sqrt()
    SP=(HP**2+12*P/(1+3*v2)).sqrt()
    G=(1+3*v2)*(1+3*v2).sqrt()/(2*(I(3)**3).sqrt().sqrt()*(1+v))
    return f,Y,B,P,SB,SP,G

def check(M=1000):
    assert M%20==0
    max1=(0,None)
    max2=(0,None)
    minmon=(100*S,None)
    for i in range(M):
        v=I(i*S//M,ceildiv((i+1)*S,M),raw=True)
        f,Y,B,P,SB,SP,G=params(v)
        if i<9*M//20:
            a=(4*v).mx(I.rat(19,12))
            mon=2*a*Y
            assert mon.l>=S,(i,mon)
            minmon=min(minmon,(mon.l,i),key=lambda x:x[0])
            r=G*(SP+I.rat(3,2)/(a-v/2))*(SB*(2*a+v)+B)/(B**2*exppoly(2*a*Y))
            max1=max(max1,(r.u,i),key=lambda x:x[0])
            assert r.u*5<7*S,(i,r)
        else:
            b=(4*(1-v)).mx(I.rat(19,12)*(1-v)/v).mx(I.rat(83,100)*(1+3*v**2))
            J=I.rat(3,2)*(1-v)/(b-(1-v)/2)
            r=G*(v*SP+J)*(v*SB+B*J)/(v*B*(B-P)*exppoly(2*b*v*f))
            max2=max(max2,(r.u,i),key=lambda x:x[0])
            assert r.u<S,(i,r)
    print('boxes',M,'max R1',max1[0]/S,'box',max1[1],
          'max R2',max2[0]/S,'box',max2[1],'minmon',minmon[0]/S)
    print('exact scaled bounds:',max1[0],max2[0],minmon[0],'scale',S)

if __name__=='__main__':
    check()
