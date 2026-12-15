#!/usr/bin/env python3
"""Pure-integer certificate: no MPFR, transcendental library or floating-point decisions."""
from fractions import Fraction as Q
from functools import lru_cache

BITS=2048
S=1<<BITS
A=512
J=2048

def ceildiv(x,y):
    assert y>0
    return -((-x)//y)

class I:
    """Closed dyadic enclosure [l/S,h/S]; every operation rounds outward."""
    __slots__=('l','h')
    def __init__(self,l,h=None,raw=False):
        if raw:self.l,self.h=l,h
        else:
            l=Q(l);h=l if h is None else Q(h)
            self.l=l.numerator*S//l.denominator
            self.h=ceildiv(h.numerator*S,h.denominator)
        assert self.l<=self.h
    def __add__(a,b):
        if not isinstance(b,I):b=I(b)
        return I(a.l+b.l,a.h+b.h,True)
    __radd__=__add__
    def __neg__(a):return I(-a.h,-a.l,True)
    def __sub__(a,b):return a+-b if isinstance(b,I) else a+I(-b)
    def __rsub__(a,b):return -a+b
    def __mul__(a,b):
        if not isinstance(b,I):
            b=Q(b);l=a.l*b.numerator;h=a.h*b.numerator
            return I(min(l,h)//b.denominator,ceildiv(max(l,h),b.denominator),True)
        v=[a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h]
        return I(min(v)//S,ceildiv(max(v),S),True)
    __rmul__=__mul__
    def __truediv__(a,b):
        if not isinstance(b,I):
            b=Q(b);assert b>0
            return a*Q(b.denominator,b.numerator)
        assert b.l>0
        return a*I(S*S//b.h,ceildiv(S*S,b.l),True)
    def box(a,digits):
        D=10**digits
        return a.l*D//S,ceildiv(a.h*D,S)

@lru_cache(None)
def log2():
    # log 2 = 2 atanh(1/3). Positive series, geometric tail bound.
    n=800
    s=sum((I(Q(2,(2*j+1)*3**(2*j+1))) for j in range(n)),I(0))
    return s+I(0,Q(9,4*(2*n+1)*3**(2*n+1)))

def exp_small(x):
    assert 0<=x.l<=x.h<=S//2
    t=s=I(1)
    for j in range(1,201):
        t=t*x/j
        s=s+t
    # Subsequent ratios are <=1/2, so the omitted tail <=2 times next term.
    next_term=t*x/201
    return s+I(0,2*next_term.h,True)

@lru_cache(None)
def exp_terms():
    t=I(1);out=[t]
    for j in range(1,J+2):
        t=t*Q(A,j);out.append(t)
    return tuple(out)

def gamma_near_one(d):
    assert 0<=d<Q(1,100000)
    # Gamma(1+d)=A^(1+d)*int_0^1 u^d exp(-A*u) du + tail.
    # Taylor remainder of exp(-x) has sign (-1)^(J+1) for x>=0.
    # Consecutive odd/even truncations give integral lower/upper bounds.
    terms=exp_terms();v=I(0)
    for j,t in enumerate(terms[:-1]):
        term=t/(j+1+d)
        v=v+term if j%2==0 else v-term
    assert J%2==0
    w=v-terms[-1]/(J+2+d)
    integral=I(w.l,v.h,True)
    assert integral.l>0
    # A=2^9, exp(9*d*log 2) is in the small positive range.
    factor=A*exp_small(9*d*log2())
    # For t>=A, t^d<=t, hence tail <=(A+1)e^-A <(A+1)(3/8)^A.
    return factor*integral+I(0,(A+1)*Q(3,8)**A)

def rgamma(k,d):
    # All actual arguments are k+1+d, k>=0.
    g=gamma_near_one(d)
    assert g.l>0
    y=I(1)/g
    for j in range(1,k+1):
        y=y/(j+d)
    return y

def certify(a,b,x,n,scale=20):
    a,b,x=map(Q,(a,b,x))
    N=220
    assert 1<a<b<2 and N%2==0 and a*N+b>x
    c=[rgamma(k,(a-1)*k+b-1) for k in range(N+1)]
    w=sum((c[k]*((-x)**k) for k in range(N+1)),I(0))
    print('a,b,x,n:',a,b,x,n,flush=True)
    print('E(-x) upper truncation enclosure numerator / 10^25:',w.box(25),flush=True)
    assert w.h<0
    q=[I(1)]+[(c[k]/c[0])*((-scale)**k) for k in range(1,n+1)]
    h=[I(1)]
    for j in range(1,n+1):
        h.append(-sum((q[k]*h[j-k] for k in range(1,j+1)),I(0)))
    print('H coefficient',n,'enclosure numerator / 10^20:',h[n].box(20),flush=True)
    assert h[n].h<0
    assert w.box(25)[1]<0 and h[n].box(20)[1]<0
    return w.box(25),h[n].box(20)

def main():
    # The first parameter repeats the previous MPFR sign without that primitive.
    # The second is a new strictly lower derivative order, found independently.
    assert certify('1.00000001','1.00000001038417','28.1053',117)==(
        (-47777170618,-47777170617),(-17632741157405,-17632741157404))
    assert certify('1.000000000001','1.00000000000102755','38.34286',79)==(
        (-2714603,-2714602),(-740306938520,-740306938519))
    print('PASS: two exact rational Gamma enclosures, negative witnesses and negative reciprocal coefficients')

if __name__=='__main__':main()
