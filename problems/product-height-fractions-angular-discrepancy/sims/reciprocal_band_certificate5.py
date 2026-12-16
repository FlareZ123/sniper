#!/usr/bin/env python3
"""Exact dyadic interval certificate for first critical-line zero and reciprocal bands.
No external libraries or floating-point computations are used for assertions.
All interval endpoints are integers in units 2^-128. See accompanying proof.
"""
from fractions import Fraction as F
from functools import lru_cache
from math import factorial

S = 1 << 128

def ceildiv(n, d):
    assert d > 0
    return -((-n) // d)

class I:
    __slots__ = ('lo', 'hi')
    def __init__(self, lo, hi=None, raw=False):
        if isinstance(lo, I) and hi is None:
            self.lo, self.hi = lo.lo, lo.hi
            return
        if hi is None: hi = lo
        if raw:
            self.lo, self.hi = lo, hi
        else:
            lo, hi = F(lo), F(hi)
            self.lo = (lo.numerator*S)//lo.denominator
            self.hi = ceildiv(hi.numerator*S, hi.denominator)
        assert self.lo <= self.hi
    def __add__(a,b):
        b=I(b); return I(a.lo+b.lo,a.hi+b.hi,raw=True)
    __radd__=__add__
    def __neg__(a): return I(-a.hi,-a.lo,raw=True)
    def __sub__(a,b): return a+-I(b)
    def __rsub__(a,b): return I(b)+-a
    def __mul__(a,b):
        b=I(b); vals=(a.lo*b.lo,a.lo*b.hi,a.hi*b.lo,a.hi*b.hi)
        return I(min(vals)//S,ceildiv(max(vals),S),raw=True)
    __rmul__=__mul__
    def inv(a):
        if a.hi<0: return -(-a).inv()
        assert a.lo>0, ('reciprocal crosses zero',a.lo,a.hi)
        return I(S*S//a.hi,ceildiv(S*S,a.lo),raw=True)
    def __truediv__(a,b): return a*I(b).inv()
    def __rtruediv__(a,b): return I(b)*a.inv()
    def sq(a):
        lo=0 if a.lo<=0<=a.hi else min(a.lo*a.lo,a.hi*a.hi)//S
        return I(lo,ceildiv(max(a.lo*a.lo,a.hi*a.hi),S),raw=True)
    def __pow__(a,n):
        assert isinstance(n,int) and n>=0
        r=I(1)
        while n:
            if n&1:r=r*a
            a=a.sq(); n>>=1
        return r
    def absup(a): return I(max(abs(a.lo),abs(a.hi)),raw=True)
    def widen(a,b):
        b=I(b); assert b.hi>=0
        return I(a.lo-b.hi,a.hi+b.hi,raw=True)
    def positive(a): return a.lo>0
    def less(a,b): return a.hi < I(b).lo
    def greater(a,b): return a.lo > I(b).hi
    def decimal(a,d=6):
        # outward displayed decimal rational bounds
        t=10**d
        return (a.lo*t//S,ceildiv(a.hi*t,S))

class C:
    __slots__=('re','im')
    def __init__(self,r=0,i=0):
        if isinstance(r,C): self.re,self.im=r.re,r.im
        else: self.re,self.im=I(r),I(i)
    def __add__(a,b):
        b=C(b);return C(a.re+b.re,a.im+b.im)
    __radd__=__add__
    def __neg__(a):return C(-a.re,-a.im)
    def __sub__(a,b):return a+-C(b)
    def __rsub__(a,b):return C(b)+-a
    def __mul__(a,b):
        b=C(b);return C(a.re*b.re-a.im*b.im,a.re*b.im+a.im*b.re)
    __rmul__=__mul__
    def sq(a): return C(a.re.sq()-a.im.sq(),2*a.re*a.im)
    def inv(a):
        r=(a.re.sq()+a.im.sq()).inv()
        return C(a.re*r,-a.im*r)
    def __truediv__(a,b): return a*C(b).inv()
    def __rtruediv__(a,b): return C(b)*a.inv()
    def scale(a,b):return C(a.re*b,a.im*b)
    def abs1(a): return a.re.absup()+a.im.absup()
    def abs2(a): return a.re.sq()+a.im.sq()
    def widen(a,r): return C(a.re.widen(r),a.im.widen(r))
    def exp(a):
        # Scale to |z| <= |Re z|+|Im z| <= 1.
        k=0
        while a.abs1().hi>S:
            a=a.scale(F(1,2)); k+=1
        assert a.abs1().hi<=S
        # |e^z - sum_0^48 z^j/j!| <= e/49! < 1/S.
        assert 3*S < factorial(49)
        t=C(1);r=C(1)
        for j in range(1,49):
            t=(t*a).scale(F(1,j));r=r+t
        r=r.widen(I(1,raw=True))
        for _ in range(k):r=r.sq()
        return r
    def decimal(a,d=6): return (a.re.decimal(d),a.im.decimal(d))

# log(n) by atanh series after exact binary scaling to [1,2).
# For z in [0,1/3], 2*sum_{j>=64} z^(2j+1)/(2j+1)
# <= 3*3^(-129) < 1/S.
def log_from_ratio(n,d):
    z=I(F(n-d,n+d)); z2=z.sq();p=z;r=I(0)
    assert 0<=z.lo and 3*z.hi<=S+3  # rational z <=1/3 by n<=2*d
    assert d<=n<=2*d and 3*S<3**129
    for j in range(64):
        r=r+2*p/(2*j+1);p=p*z2
    return I(r.lo,r.hi+1,raw=True)
LOG2=log_from_ratio(2,1)
@lru_cache(None)
def logint(n):
    assert n>=1
    e=n.bit_length()-1
    return log_from_ratio(n,1<<e)+e*LOG2

def power(n,w):
    """Positive integer base n to complex interval exponent w."""
    return C(w).scale(logint(n)).exp()

B=[F(1,6),-F(1,30),F(1,42),-F(1,30),F(5,66),-F(691,2730),F(7,6),-F(3617,510)]

def rising(w,j):
    r=C(1)
    for i in range(j):r=r*(w+i)
    return r

def emcoef(w,j):
    return rising(w,2*j-1).scale(B[j-1]/factorial(2*j))

def emerror(w,m,J):
    # Periodic Bernoulli bound <= 2*zeta(2J)/(2*pi)^(2J) < 4/6^(2J).
    # Remainder <= above * |(w)_{2J}| * m^(1-Re(w)-2J)/(Re(w)+2J-1).
    # Use product of l1 norms instead of absolute values.
    a=I(F(4,6**(2*J)))
    for j in range(2*J):a=a*(w+j).abs1()
    a=a*power(m,C(1-w.re-2*J)).re/(w.re+2*J-1)
    assert a.hi>=0
    return I(max(0,a.lo),a.hi,raw=True)

def hurwitz_tail(w,m,J=8):
    w=C(w)
    z=power(m,1-w)/(w-1)+power(m,-w).scale(F(1,2))
    for j in range(1,J+1):
        z=z+emcoef(w,j)*power(m,1-w-2*j)
    return z.widen(emerror(w,m,J))

def hz(w,m=1,M=64):
    # Analytic continuation, for all input values used here.
    assert 1<=m<=M
    z=C(0)
    for n in range(m,M):z=z+power(n,-w)
    return z+hurwitz_tail(w,M)

# 1. Locate a critical-line zero without trusting an external zero table.
TC=F(1413472514,100000000) # 14.13472514
RAD=F(1,10**7)
STEP=F(1,10**6)
z0=C(F(1,2),TC)
f0=hz(z0)
f1=hz(z0+STEP)
dif=(f1-f0).scale(1/STEP)
# On |z-z0|<=1/4, |zeta(z)|<40 by J=1 Euler-Maclaurin at m=32
# with |z|<15, |z+1|<16, Re z>=1/4, |z-1|>13.
# Thus |zeta''|<=5120 on |z-z0|<=1/8 by Cauchy; for the real step
# derivative error is <= 2560*STEP.  L1 bound on f0 and a coordinate
# lower bound on the derivative suffice for Rouche on |z-z0|=RAD.
assert f0.abs1().less(F(1,10**8))
assert dif.abs2().greater(F(3,5)**2)
assert F(3,5)-2560*STEP>F(1,2)
assert F(1,10**8)+2560*RAD*RAD < F(1,2)*RAD
print('zero disk center=',TC,'radius=',RAD,'zeta0 box x 1e12:',f0.decimal(12),'secant x 1e6:',dif.decimal(6))
# Symmetry z -> 1-conj(z) and uniqueness force its zero onto Re=1/2.
# The corresponding half-zero is enclosed by this fixed interval.
s=C(F(1,4),I((TC-RAD)/2,(TC+RAD)/2))

# 2. Bound all large k using the J=1 expansion from the A76 proof.
# Compute zeta(2s-1) on the *whole* zero interval; its real part=-1/2.
z=hz(2*s-1)
w=z/(s-1)
# Since |1-2^(1-s)| >= 2^(3/4)-1 > 2/3 and |w| > 3/20,
# leading magnitude > (1/10) k^(3/4).
assert w.abs2().greater(F(3,20)**2)
assert F(5,3)**4 < 8
# zeta(3/2)<3 by integral test. |s|<36/5=7.2, |s+1|<37/5=7.4.
# C= zeta(3/2)*(|s|/12+|s(s+1)|/15) < 3*(.6+3.552)< 13.
assert s.abs2().less(F(36,5)**2)
assert (s+1).abs2().less(F(37,5)**2)
assert 3*(F(36,5)/12+F(36,5)*F(37,5)/15)<13
# Rk-R2k magnitude < 13*(1+2^(-5/4))*k^(-5/4) < 19.5*k^(-5/4).
# For k>=14, 14^2>195, so it cannot cancel leading term.
assert 14**2 > 195
print('large-band proof: zeta(2s-1)/(s-1) box x 1e6:',w.decimal(6),'all k>=14')

# 3. Exact interval enclosure for finite k=1..13 using p<=P direct sum
# and Euler-Maclaurin on the p>P tail. At the zero zeta(2s)=0, so
# hz(2s,P+1)=-sum_{p<=P}p^(-2s), eliminating cancellation at the pole.
P=16;J=4;m=P+1
pneg={n:power(n,-s) for n in range(1,2*13*P+1)}
h0=hz(2*s-1,m)
h1=-sum((pneg[n].sq() for n in range(1,P+1)),C(0))
higher={j:emcoef(s,j)*hz(2*s+2*j-1,m) for j in range(1,J+1)}
# Bound the summed Euler-Maclaurin remainder. For p>P, the sum p^(1-2*Re(s)-2J)
# is at most P^(2-2*Re(s)-2J)/(2*Re(s)+2J-2), by integral comparison.
# C_J(s) is obtained from the bound at m=1.
errconst=emerror(s,1,J)
psum=power(P,C(2-2*s.re-2*J)).re/(2*s.re+2*J-2)
for k in range(1,14):
    a=sum((pneg[p]*pneg[q] for p in range(1,P+1) for q in range(k*p,2*k*p)),C(0))
    a=a+(power(k,1-s)-power(2*k,1-s))/(s-1)*h0
    a=a+(power(k,-s)-power(2*k,-s)).scale(F(1,2))*h1
    for j in range(1,J+1):
        a=a+(power(k,1-s-2*j)-power(2*k,1-s-2*j))*higher[j]
    err=errconst*psum*(power(k,C(1-s.re-2*J)).re+power(2*k,C(1-s.re-2*J)).re)
    a=a.widen(err)
    # For k=1 the original numerator additionally subtracts zeta(2s), zero here.
    assert a.abs2().greater(F(1,4)), ('finite-band nonzero failed', k, a.decimal(),err.decimal(12))
    print('k=%2d  box x 1e6:'%k,a.decimal(6),'remainder x 1e12:',err.decimal(12))
print('PASS: every integer k>=1 detects a critical-line zero.')
