#!/usr/bin/env python3
"""Exact fixed-point interval checker for the capped-strip q-SGS exclusion.
Only integer arithmetic, rational constants, and Taylor series with proved tails.
No floating point operation enters an assertion. Optional START END restrict the
128 harmonic cells; the 4096 gain cells and scalar bounds always run.
"""
from fractions import Fraction
from math import factorial, isqrt
from functools import lru_cache
import sys
S=10**25

def ceildiv(a,b):
    return -((-a)//b)

class I:
    __slots__=('l','h')
    def __init__(self,a=0):
        if isinstance(a,I): self.l,self.h=a.l,a.h;return
        q=Fraction(a)*S
        self.l=q.numerator//q.denominator
        self.h=ceildiv(q.numerator,q.denominator)
    @staticmethod
    def raw(l,h):
        a=object.__new__(I);a.l=l;a.h=h;return a
    def __add__(a,b):
        b=I(b);return I.raw(a.l+b.l,a.h+b.h)
    __radd__=__add__
    def __neg__(a):return I.raw(-a.h,-a.l)
    def __sub__(a,b):return a+-I(b)
    def __rsub__(a,b):return I(b)+-a
    def __mul__(a,b):
        b=I(b);v=(a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h)
        return I.raw(min(v)//S,ceildiv(max(v),S))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=I(b);assert b.l*b.h>0
        pairs=[(u*S,v) for u in (a.l,a.h) for v in (b.l,b.h)]
        return I.raw(min(u//v for u,v in pairs),max(ceildiv(u,v) for u,v in pairs))
    def __rtruediv__(a,b):return I(b)/a
    def __pow__(a,n):
        assert n>=0
        r=I(1)
        while n:
            if n&1:r=r*a
            a=a*a;n//=2
        return r
    def __repr__(a):return f'[{a.l/S:.12g},{a.h/S:.12g}]' # diagnostic only
    def gt(a,b):return a.l>I(b).h
    def lt(a,b):return a.h<I(b).l

def hull(a,b):return I.raw(min(a.l,b.l),max(a.h,b.h))
def sqrt(a):
    a=I(a);assert a.l>=0
    return I.raw(isqrt(a.l*S),isqrt(a.h*S)+1)

def atan_small(q):
    # Alternating series at q>1, for atan(1/q), 61 terms.
    a=sum((Fraction((-1)**k,(2*k+1)*q**(2*k+1)) for k in range(61)),Fraction(0))
    b=a-Fraction(1,123*q**123)
    return hull(I(a),I(b))
pi=16*atan_small(5)-4*atan_small(239)
assert pi.gt('3.1415926535897932384626') and pi.lt('3.1415926535897932384627')
# |x|<=4; Taylor remainders after degrees 50/51 are <1/S.
assert Fraction(4**51,factorial(51))*S<1
assert Fraction(4**52,factorial(52))*S<1

@lru_cache(maxsize=30000)
def trigpoint(m,cosine):
    assert abs(m)<=4*S
    l=h=S if cosine else m
    a=b=l;mm=m*m;ss=S*S
    for k in range(1,26):
        den=ss*(2*k)*(2*k-1 if cosine else 2*k+1)
        l,h=(-h*mm)//den,ceildiv(-l*mm,den)
        a+=l;b+=h
    return a-1,b+1

def trig(a,cosine):
    a=I(a);m=(a.l+a.h)//2
    p=(pi.l+pi.h)//2
    k=(m+p)//(2*p)
    r=a-2*k*pi;m=(r.l+r.h)//2
    l,h=trigpoint(m,cosine)
    d=max(m-r.l,r.h-m)
    return I.raw(max(-S,l-d),min(S,h+d))

def sin(a):return trig(a,False)
def cos(a):return trig(a,True)

assert 2*Fraction(1,8)**21/factorial(21)*S<1
# exp(-60)<1/S, since exp(3)>20 from its positive Taylor sum.
assert sum((Fraction(3**k,factorial(k)) for k in range(10)),Fraction(0))>20
assert 20**20>S

@lru_cache(maxsize=60000)
def exppoint(m):
    if m<=-60*S:return (0,1)
    k=0
    while 8*abs(m)>S*(1<<k):k+=1
    den=S*(1<<k);l=h=S;a=b=S
    for j in range(1,21):
        x,y=l*m,h*m
        l,h=min(x,y)//(den*j),ceildiv(max(x,y),den*j)
        a+=l;b+=h
    a=max(0,a-1);b+=1
    for _ in range(k):a,b=a*a//S,ceildiv(b*b,S)
    return a,b

def exp(a):
    a=I(a);return I.raw(exppoint(a.l)[0],exppoint(a.h)[1])

Y=I(7); B=I('4.2');b=hull(I('4.198'),B);x=b/10
smax=I('.0001');C=I(400);U=exp(B+smax)/C

def root(C,t):
    if t.h==0:return 2*pi
    if C.h==0:return pi
    lo=I('.5');hi=I(1)
    for _ in range(45):
        mid=(lo+hi)/2
        d=C*sin(pi*mid)+2*pi*t*mid*cos(pi*mid)
        if d.gt(0):lo=mid
        elif d.lt(0):hi=mid
        else:break
    return 2*pi*hull(lo,hi)

def primitive(k,v):
    def f(a):return sin(a*v)/a
    def g(a):return -v*cos(a*v)/a+sin(a*v)/(a*a)
    return (f(k)-(f(k-1)+f(k+1))/2,(g(1+k)+g(1-k))/2)

# Odd side modes 1..199, top/bottom modes 1..64.
ns=list(range(1,201,2));hs=list(range(1,65))
ks=[pi*n/(2*Y) for n in ns]; kh=[pi*n for n in hs]
Fh=[sin(k/10) for k in kh];Av=[]
for k in ks:
    ar=primitive(k,2*pi);br=primitive(k,Y)
    Av.append((br[0]-ar[0],br[1]-ar[1]))
ch=1-cos(Y);sh=Y*sin(Y);EB=exp(B)
Ah=[]
for n,k in zip(hs,kh):
    sg=(-1)**n;den=B*B+k*k;d=1-sg*EB
    Ah.append((2*k*d/den,2*B*k*((-sg*EB)*den-2*B*d)/(den*den)))
lf=[exp(-k*x)*(1-exp(-2*k*(b-x)))/(1-exp(-2*k*b)) for k in ks]
rf=[exp(-k*(b-x))*(1-exp(-2*k*x))/(1-exp(-2*k*b)) for k in ks]

def coeff(t):
    C=1-t;D=1+(B-1)*t
    l=root(C,t);r=root(D,t);v=[]
    for n,k,(d,e),L,R in zip(ns,ks,Av,lf,rf):
        f,g=primitive(k,l);F,G=primitive(k,r)
        factor=2/Y*((-1)**((n-1)//2))
        v.append(factor*((C*(f+d)+t*(g+e))*L+EB*(D*(F+d)+t*(G+e))*R))
    h=[((1-t)*ch+t*sh)*j+t*ch*k for j,k in Ah]
    return v,h

def val(cs,y):
    v,h=cs
    s=sum((a*sin(k*(y+Y)) for a,k in zip(v,ks)),I(0))
    for a,k,sk in zip(h,kh,Fh):
        j=k/b
        s+=a*sk*exp(-j*(Y-y))*(1+exp(-2*j*y))/(1+exp(-2*j*Y))
    return s+I('.000003')

def Q(y):
    k=pi/b;r=exp(-k*y)
    return 4*b/pi*I('.999999')*sin(pi/10)*r*(1-exp(-2*k*(Y-y)))/(1+exp(-2*k*Y))-2*b/3*r**3/(1-r*r)

def eta(t):return 7*t/(1+I('1.5')*t)

def gain(t):
    h=7/(1+I('1.5')*t);e=h*t;z=e*e
    # Alternating Taylor lower bound on sinc, upper on (1-cos)/e^2.
    sinc=1-z/6+z*z/120-z*z*z/5040+z**4/362880-z**5/39916800
    cc=I('.5')-z/24+z*z/720-z**3/40320+z**4/3628800
    return (2*pi-e)*h*sinc-(1-I('.58')*t)*h*h*cc

def scalar_checks():
    assert exp(B+smax).lt('66.7')
    ux=exp(I('.4201'))/400
    # sum r^2 u^r (r>=2) <= 5u^2; sum r u^r <=3u^2; sum u^r<=2u^2
    assert ((4-3*ux+ux*ux)/(1-ux)**3).lt(5)
    assert ((2-ux)/(1-ux)**2).lt(3)
    assert (1/(1-ux)).lt(2)
    assert (5*49*ux).lt(1)
    assert (16*I('2.8')*ux).lt('.18')
    assert (I('.42')*I('2.8')*3/2+2*(2*pi)).lt(16)
    # harmonic majorants for orders >=2, uniformly throughout rectangle.
    bmin=I('4.198')
    e1=I('.1')+I('.9')*exp(-2*bmin)+exp(-I('1.8')*bmin)
    e2=I('.9')*exp(-2*bmin)+I('.1')*exp(-bmin)+exp(-I('1.9')*bmin)
    assert (e1+e2).lt('.105')
    v=I('.1')*(2*B+sqrt((2*pi)**2+I('.99')*B*B/3))+I('.9')*sqrt((2*pi)**2+I('.19')*B*B/3)*exp(-2*bmin)
    assert v.lt('1.52')
    # Tails of harmonic Fourier sums. |coeff|<=2sup, side ratios<=2e^-kx.
    xm=bmin/10;xr=9*bmin/10
    left=28*exp(-pi*201*xm/14)/(1-exp(-pi*xm/7))
    right=4*EB*I('15.4')*exp(-pi*201*xr/14)/(1-exp(-pi*xr/7))
    top=4*EB*(B*ch+sh)*exp(-pi*65*(Y-2*pi)/B)/(1-exp(-pi*(Y-2*pi)/B))
    assert (left+right+top).lt('.000003'), (left,right,top)
    assert (1-exp(-2*pi*bmin/14)).gt('.5')
    # N>=20990 for d*s<=.0002; conservative cosine and interpolation loss.
    assert (1-(pi/20000)**2/2).gt('.999999')
    # On a radius .1 disk, |Phi|<=6.5[-log(1-U')]<6.5*.21.
    up=exp(B+I('.1001'))/400
    assert (1-up).gt(exp(-I('.21')))
    assert (2*I('6.5')*I('.21')/I('.01')).lt(300)
    # d*epsilon <= 3e-6 for d=1,2.
    assert (2*300*(2*smax)**2/8).lt('.00000300001')
    # For gamma<.01, L<=66.8 gamma s and 28L<=.0018704.
    assert (I('66.7')/(1-I('66.7')*I('.01')*smax)).lt('66.8')
    assert (I('.0098')-2*28*I('66.8')*I('.01')*smax).gt('.006')
    assert (13888*I('66.8')).lt(930000)
    assert exp(I(10)).gt(4000) and exp(I(30)).gt(18600000)
    # Gain certificate, including t=0 by polynomial continuation.
    gm=10*S
    for i in range(4096):
        t=hull(I(i)/4096,I(i+1)/4096);g=gain(t)-(1-t)-I('.18')
        assert g.gt('.1'), (i,g)
        gm=min(gm,g.l)
    print('gain lower:',I.raw(gm,gm),flush=True)

if __name__=='__main__':
    scalar_checks()
    start=int(sys.argv[1]) if len(sys.argv)>1 else 0
    end=int(sys.argv[2]) if len(sys.argv)>2 else 128
    assert 0<=start<end<=128
    minmargin=S;minq=S
    c0=coeff(I(start)/128)
    for i in range(start,end):
        t0=I(i)/128;t1=I(i+1)/128;t=hull(t0,t1)
        c1=coeff(t1)
        y=hull(2*pi-eta(t1),2*pi-eta(t0))
        q=Q(y)
        hv=max(val(c0,y).h,val(c1,y).h)
        # Convexity in t bounds the leading boundary data by linear interpolation.
        h=I.raw(0,hv)
        tail=(I('.105')+I('1.52')*t*t)*U*U/(2*(1-U))
        margin=q-exp(smax)*h/C-tail
        assert q.gt('.0098'), (i,q)
        assert margin.gt('.00201'), (i,margin)
        minmargin=min(minmargin,margin.l);minq=min(minq,q.l)
        c0=c1
    print('PASS harmonic cells',start,end,'margin',I.raw(minmargin,minmargin),'Q',I.raw(minq,minq),flush=True)
