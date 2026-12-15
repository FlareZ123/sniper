#!/usr/bin/env python3
"""Outward-rounded interval evaluation of A112's exact balance constant.

The analytic product/series/tail/quadrature bounds are proved in
im-results/exact-balance-constant-agent112.md. Only the Python standard
library is used. Decimal elementary arithmetic uses directed rounding;
sqrt and exp use their documented correctly rounded results, widened
by one representable number on each side.
"""
from decimal import Decimal as D, Context, ROUND_FLOOR, ROUND_CEILING, ROUND_HALF_EVEN
from fractions import Fraction as Q
import sys

PREC=42
LO=Context(prec=PREC,rounding=ROUND_FLOOR)
HI=Context(prec=PREC,rounding=ROUND_CEILING)
NEAR=Context(prec=PREC,rounding=ROUND_HALF_EVEN)

class I:
    __slots__=("lo","hi")
    def __init__(self,a,b=None):
        self.lo=D(a)
        self.hi=D(a if b is None else b)
        assert self.lo<=self.hi
    def __repr__(self): return f"[{self.lo}, {self.hi}]"
    def __add__(self,b):
        b=as_i(b)
        return I(LO.add(self.lo,b.lo),HI.add(self.hi,b.hi))
    __radd__=__add__
    def __neg__(self): return I(self.hi.copy_negate(),self.lo.copy_negate())
    def __sub__(self,b): return self+-as_i(b)
    def __rsub__(self,b): return as_i(b)+-self
    def __mul__(self,b):
        b=as_i(b)
        if self.lo>=0 and b.lo>=0:
            return I(LO.multiply(self.lo,b.lo),HI.multiply(self.hi,b.hi))
        pairs=[(a,c) for a in (self.lo,self.hi) for c in (b.lo,b.hi)]
        return I(min(LO.multiply(a,c) for a,c in pairs),max(HI.multiply(a,c) for a,c in pairs))
    __rmul__=__mul__
    def __truediv__(self,b):
        b=as_i(b)
        assert b.lo>0 or b.hi<0
        if self.lo>=0 and b.lo>0:
            return I(LO.divide(self.lo,b.hi),HI.divide(self.hi,b.lo))
        pairs=[(a,c) for a in (self.lo,self.hi) for c in (b.lo,b.hi)]
        return I(min(LO.divide(a,c) for a,c in pairs),max(HI.divide(a,c) for a,c in pairs))
    def __rtruediv__(self,b): return as_i(b)/self
    def __pow__(self,n):
        assert isinstance(n,int) and n>=0
        p=I(1); a=self
        while n:
            if n&1: p=p*a
            n>>=1
            if n: a=a*a
        return p
    def sqrt(self):
        assert self.lo>=0
        low=NEAR.next_minus(NEAR.sqrt(self.lo)) if self.lo>0 else D(0)
        return I(low,NEAR.next_plus(NEAR.sqrt(self.hi)))
    def exp(self):
        return I(NEAR.next_minus(NEAR.exp(self.lo)),NEAR.next_plus(NEAR.exp(self.hi)))

def as_i(x): return x if isinstance(x,I) else I(x)
def qlo(q): return LO.divide(D(q.numerator),D(q.denominator))
def qhi(q): return HI.divide(D(q.numerator),D(q.denominator))
def atan_bounds(d,k):
    s=sum((Q((-1)**j,(2*j+1)*d**(2*j+1)) for j in range(k)),Q(0))
    t=s+Q((-1)**k,(2*k+1)*d**(2*k+1))
    return min(s,t),max(s,t)

# Machin's identity and alternating series establish the pi interval.
a,b=atan_bounds(5,100); c,d=atan_bounds(239,50)
PI=I(qlo(16*a-4*d),qhi(16*b-4*c))
assert D("3.14159265358979323846264338327950288")<PI.lo<PI.hi<D("3.14159265358979323846264338327950289")

M=80
H=I("0.05")
U=40
N=U*20
zeta={2:PI**2/6,4:PI**4/90,6:PI**6/945,8:PI**8/9450}
tail={j:zeta[j]-sum((I(1)/(m**j) for m in range(1,M+1)),I(0)) for j in zeta}
assert all(t.lo>0 for t in tail.values())

def sh_ch(x):
    """Intervals for sinh(x)/x and cosh(x), using positive series."""
    x2=x*x
    s=c=ts=tc=I(1)
    for k in range(1,100):
        ts=ts*x2/((2*k)*(2*k+1))
        tc=tc*x2/((2*k-1)*(2*k))
        s=s+ts; c=c+tc
        # Both next ratios and all subsequent ratios are <=1/2.
        if (max(ts.hi,tc.hi)<D("1e-36") and
                HI.multiply(D(2),x2.hi) <= D((2*k+1)*(2*k+2))):
            # The positive remainder is at most the last included term.
            return I(s.lo,HI.add(s.hi,ts.hi)),I(c.lo,HI.add(c.hi,tc.hi))
    raise RuntimeError("sinh/cosh series did not reach tail criterion")

def value(u):
    if u.hi==0: return I(1)
    a=u/PI
    p=I(1); g1=I(0); g2=I(0)
    for m in range(1,M+1):
        s,c=sh_ch(a/m)
        p=p/s
        g=c/s-1
        g1=g1+g
        g2=g2+g/(m*m)
    # Euler-product log tail bounded by t-t^2/2 <= log(1+t) <= t.
    a2=a*a; a4=a2*a2; a6=a4*a2
    ell_hi=a2*tail[2]/6
    ell_lo=ell_hi-a4*tail[4]/180
    p=p*(-I(ell_lo.lo,ell_hi.hi)).exp()
    # Partial fraction g tail bounded by t-t^2 <= t/(1+t) <= t-t^2+t^3.
    g1lo=a2*tail[2]/3-a4*tail[4]/45
    g1hi=g1lo+2*a6*tail[6]/945
    g2lo=a2*tail[4]/3-a4*tail[6]/45
    g2hi=g2lo+2*a6*tail[8]/945
    g1=g1+I(g1lo.lo,g1hi.hi)
    g2=g2+I(g2lo.lo,g2hi.hi)
    u2=u*u
    r11=18*g1/u2
    r22=225*(1-r11)/u2
    r12=270*g2/(PI**2*u2)
    assert r22.lo>0 and r12.lo>0
    ans=p/(r22*(r12*r12+u2*r22*r22/225)).sqrt()
    # The analytical spectral representation gives 0<F_B<=1.
    return I(max(D(0),ans.lo),min(D(1),ans.hi))

values=[]
for k in range(N+1):
    values.append(value(k*H))
    if k%100==0: print("grid",k,"u",k*H,"F interval",values[-1],flush=True)

# Composite trapezoid, with a rigorous integral bound on |F''|.
tr=H*(sum(values[1:-1],I(0))+(values[0]+values[-1])/2)
# F_B is decreasing. Right interval endpoint bounds u^2 in each cell.
int0=H*sum((I(v.hi) for v in values[:-1]),I(0))
int2=H*sum(((k*H)**2*I(values[k-1].hi) for k in range(1,N+1)),I(0))
S=I(1)/18
err=H**2/8*(S*int0+S*S*int2)
# Two positive eigenvalues >=1/(2pi^2) give the infinite tail bound.
inf_tail=I(values[-1].hi)*(U*U+4*PI**4)/U
integral=I((tr-err).lo,(tr+err+inf_tail).hi)
constant=(I(1382400)/PI**3)*integral
print("pi interval",PI)
print("trapezoid interval",tr)
print("quadrature error bound",err.hi)
print("infinite tail bound",inf_tail.hi)
print("integral interval",integral)
print("c_3 certified interval",constant)
assert constant.lo>D(293000) and constant.hi<D(293300)
print("PASS: 293000 < c_3 < 293300")
