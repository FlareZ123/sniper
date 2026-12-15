#!/usr/bin/env python3
"""Exact interval certificate for the simplex-block asymptotic variance."""
from fractions import Fraction
from white_simplex_moment103 import active_counts, ambient_counts

class I:
    def __init__(self,a,b=None):
        if isinstance(a,I): self.l,self.h=a.l,a.h
        else: self.l,self.h=Fraction(a),Fraction(a if b is None else b)
    def __add__(x,y):
        y=I(y); return I(x.l+y.l,x.h+y.h)
    __radd__=__add__
    def __neg__(x): return I(-x.h,-x.l)
    def __sub__(x,y): return x+(-I(y))
    def __rsub__(x,y): return I(y)+(-x)
    def __mul__(x,y):
        y=I(y); v=(x.l*y.l,x.l*y.h,x.h*y.l,x.h*y.h)
        return I(min(v),max(v))
    __rmul__=__mul__
    def __truediv__(x,y):
        y=I(y); assert y.l*y.h>0,(y.l,y.h)
        return x*I(1/y.h,1/y.l)
    def __rtruediv__(x,y): return I(y)/x
    def __pow__(x,n):
        if n==0: return I(1)
        if n<0: return I(1)/(x**(-n))
        out=I(1); base=x
        while n:
            if n&1: out=out*base
            base=base*base; n//=2
        return out

def solve2(M,b):
    a,c=M[0]; d,e=M[1]; det=a*e-c*d
    return [(e*b[0]-c*b[1])/det,(-d*b[0]+a*b[1])/det]

def variance_interval():
    z=I(Fraction(275327963502,10**12),Fraction(275327963503,10**12))
    u=I(Fraction(1372089403224,10**12),Fraction(1372089403228,10**12))
    A=1+z+z**4/3; Az=1+4*z**3/3; Azz=4*z**2; Azzz=8*z
    B=4*z**3/3+8*z**4/(1-2*z)
    Bz=-4*z**2*(8*z**2-4*z-1)/(2*z-1)**2
    Bzz=-8*z*(16*z**3-20*z**2+6*z+1)/(2*z-1)**3
    Bzzz=-8*(32*z**4-64*z**3+48*z**2-16*z-1)/(2*z-1)**4
    Fz=-Az*u-Bz; Fu=2*u-A
    Gz=3*Az*u+2*Bz+2*z*Azz*u+2*z*Bzz
    Gu=2*z*Az-4*u+A
    J=[[Fz,Fu],[Gz,Gu]]
    Hs=[-z**4*u/3,3*u*z**4]
    Hsp=[[-4*u*z**3/3,-z**4/3],[12*u*z**3,3*z**4]]
    Fpp=[[-Azz*u-Bzz,-Az],[-Az,I(2)]]
    Gpp=[[5*Azz*u+4*Bzz+2*z*Azzz*u+2*z*Bzzz,3*Az+2*z*Azz],
         [3*Az+2*z*Azz,I(-4)]]
    p1=solve2(J,[-Hs[0],-Hs[1]])
    second=[Hs[i]+2*(Hsp[i][0]*p1[0]+Hsp[i][1]*p1[1]) for i in range(2)]
    for i in range(2):
        for j in range(2):
            second[0]=second[0]+Fpp[i][j]*p1[i]*p1[j]
            second[1]=second[1]+Gpp[i][j]*p1[i]*p1[j]
    p2=solve2(J,[-second[0],-second[1]])
    L2=-(p1[0]**2)/(z**2)+2*(p1[1]**2)/(u**2)+p2[0]/z-2*p2[1]/u
    variance=-L2
    assert Fraction(25814,10**7)<variance.l<=variance.h<Fraction(25816,10**7)
    return variance

if __name__=='__main__':
    expected={1:(1,0),2:(6,0),3:(53,0),4:(940,8),5:(25985,440),
              6:(885026,18360),7:(34765381,760200),
              8:(1564390808,35500080),9:(80555850465,1967465808),
              10:(4707914033470,127246360080),
              11:(308180384338101,9232857963120),
              12:(22301556443321156,731779365339000)}
    b=ambient_counts(active_counts(12))
    for n,pair in expected.items(): assert b[n]==pair,(n,b[n],pair)
    v=variance_interval()
    print('exact rational variance interval:',float(v.l),float(v.h))
    print('PASS: marked counts and positive asymptotic variance')
