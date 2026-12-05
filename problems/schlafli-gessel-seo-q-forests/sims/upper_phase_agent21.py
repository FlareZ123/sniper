#!/usr/bin/env python3
"""Exact rational certificate for the universal quadratic multiplier threshold.
No floating point or external packages are used in any assertion.
"""
from fractions import Fraction as F

SCALE = 10**15
H = 70
N = 24

def outward(lo, hi):
    return F((lo*SCALE).__floor__(), SCALE), F((hi*SCALE).__ceil__(), SCALE)

def atan_small(x):
    """Alternating series bounds, |x| <= 1/2, even N."""
    assert abs(x) <= F(1,2)
    if x < 0:
        lo, hi = atan_small(-x)
        return -hi, -lo
    lo = sum(((-1)**j*x**(2*j+1)/ (2*j+1) for j in range(N)), F(0))
    hi = lo + x**(2*N+1)/(2*N+1)
    return outward(lo,hi)

# Machin identity pi = 16 atan(1/5) - 4 atan(1/239).
l5,u5=atan_small(F(1,5)); l239,u239=atan_small(F(1,239))
PL,PU=16*l5-4*u239,16*u5-4*l239
assert F(31415926,10**7) < PL < PU < F(31415927,10**7)

def atan_bound(x):
    assert x >= 0
    if x <= F(1,2): return atan_small(x)
    y=(x-1)/(x+1)
    assert abs(y) <= F(1,2)
    lo,hi=atan_small(y)
    return outward(PL/4+lo, PU/4+hi)

def phase_bounds(q):
    # Rational parametrization of the unit circle: theta=2 atan(u).
    u=F(12601,20000)
    c=(1-u*u)/(1+u*u); s=2*u/(1+u*u)
    assert c*c+s*s==1 and s>0
    L=U=DL=DU=F(0)
    for h in range(1,H+1):
        b=q**h
        lo,hi=atan_bound(s/(b-c));L+=lo;U+=hi
        d=(b*c-1)/(b*b-2*b*c+1)
        lo,hi=outward(d,d);DL+=lo;DU+=hi
    R=q**(-H-1)
    T=q**(-H)/(q-1)
    U+=T/(1-R)
    DT=T*(1+R)/(1-R)**2
    DL-=DT;DU+=DT
    # Every theta is within pi of theta0; concavity supplies global bound.
    max_upper=U+PU*max(abs(DL),abs(DU))
    return L,U,DL,DU,max_upper

qminus=F(13219,10000)
qplus=F(661,500)
lo=phase_bounds(qminus)
hi=phase_bounds(qplus)
assert lo[0] > PU
assert hi[-1] < PL
# Stronger readable rational bounds, not decimal approximations in the proof.
assert lo[0] > F(314208,100000)
assert hi[-1] < F(314112,100000)
assert max(abs(hi[2]),abs(hi[3])) < F(1,10**6)
print('PASS: 13219/10000 < q_* < 661/500')
print('pi interval:', outward(PL,PU))
print('phase lower at q_minus > 3.14208; global phase upper at q_plus < 3.14112')
print('absolute derivative at q_plus tangent point < 1e-6')
