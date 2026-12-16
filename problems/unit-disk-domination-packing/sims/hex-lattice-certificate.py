"""Exact rational certificate for the constants in the hex-lattice bound."""
from fractions import Fraction as F

def arctan_bounds(x, terms=20):
    s = sum(((-1)**k * x**(2*k+1) / (2*k+1) for k in range(terms)), F(0))
    t = (-1)**terms * x**(2*terms+1) / (2*terms+1)
    return min(s, s+t), max(s, s+t)

def sqrt_bounds(x, digits=12):
    from math import isqrt
    D = 10**digits
    a = isqrt(x.numerator*D*D//x.denominator)
    lo, hi = F(a,D), F(a+1,D)
    assert lo*lo <= x < hi*hi
    return lo, hi

# Machin identity: pi=16 arctan(1/5)-4 arctan(1/239).
a,b = arctan_bounds(F(1,5)); c,d = arctan_bounds(F(1,239))
pi_lo,pi_hi = 16*a-4*d,16*b-4*c
assert F(3141592653589,10**12) < pi_lo < pi_hi < F(3141592653590,10**12)
s3lo,s3hi = sqrt_bounds(F(3))
delta=F(1,150); beta=F(499,500); L=3-delta
sbetalo,_ = sqrt_bounds(beta); _,sdhi = sqrt_bounds(delta)
assert delta**2 + 16*(pi_hi/13)**2 < 1
t=F(3,25)
assert t*t-t**4/12 > delta
assert 1-t*t/12 >= beta
assert s3lo*L > 2+2/s3lo
assert F(4,3)<2
C0=27/(2*pi_hi)-2*s3hi
B=(1+2*delta)/s3lo * 2*delta*sdhi/(3*pi_lo*sbetalo)
C=C0-36*B
A=s3hi*L*L/2
assert C>0
assert A < F(4671,500)*C
print('PASS: exact rational upper ratio < 4671/500 = 9.342')
print('C lower',float(C),'A upper',float(A),'ratio upper',float(A/C))
