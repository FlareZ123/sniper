#!/usr/bin/env python3
"""Rational outward-bound checker for the all-order bounded-layer Fourier proof.
No floating point is used in any assertion. The analytic inequalities and
coverage of the boxes are proved in the accompanying manuscript.
"""
from fractions import Fraction as F
from math import isqrt
from functools import lru_cache

S=10**9
ES=10**20
N0=640
# Machin identity: pi=16 atan(1/5)-4 atan(1/239).
def atan_bounds(x,n):
    v=sum(((-1)**j*x**(2*j+1)/ (2*j+1) for j in range(n)),F(0))
    w=v+(-1)**n*x**(2*n+1)/(2*n+1)
    return min(v,w),max(v,w)
al,ah=atan_bounds(F(1,5),18)
bl,bh=atan_bounds(F(1,239),8)
PLO=F(3141592653589793,10**15)
PHI=F(3141592653589794,10**15)
assert PLO<16*al-4*bh<16*ah-4*bl<PHI

def down(x,s=S):
    return x.numerator*s//x.denominator
def up(x,s=S):
    return -((-x.numerator*s)//x.denominator)
def sqrtlo(x):
    assert x>=0
    return F(isqrt(x.numerator*S*S//x.denominator),S)
def sqrthi(x):
    return sqrtlo(x)+F(1,S)

def exp_upper(x):
    # x >= 0, geometric remainder for the positive Taylor series.
    assert 0<=x<=16
    t=v=F(1)
    for j in range(1,81):
        t=t*x/j
        v+=t
    return v+t*x/81/(1-x/82)
def qlo(x):
    e=exp_upper(x)
    return down(e/(1+e)**2)
@lru_cache(None)
def expneg_int(z1000):
    # z1000 is a nonnegative integer lower bound on 1000 z.
    x=F(min(z1000,200000),1000)
    t=v=F(1)
    for j in range(1,65):
        t=t*x/j
        v+=t
    return up(1/v,ES)
def expneg(x):
    assert x>=0
    return F(expneg_int(down(x,1000)),ES)
def sin2lo(l,h):
    # Distance of [l,h] to the union of rigorous enclosures of pi Z.
    # Here 0<=l<=h<=32, so j=0,...,12 covers all possibly nearest multiples.
    assert 0<=l<=h<=32
    d=min(max(F(0),j*PLO-h,l-j*PHI) for j in range(13))
    d=min(d,F(157,100))
    w=d-d**3/6+d**5/120-d**7/5040
    assert 0<=w<=1
    return down(w*w)

# Check the non-box constants as exact rational inequalities.
# Moment comparison for nonincreasing multiplicities.
a=F(1,40)
I2l=PLO**2/6; I2h=PHI**2/6
I4h=7*PHI**4/30
assert (I4h+4*a*6+6*a*a*I2h+4*a**3+a**4/2) < 16*(1-a)*I2l
assert 6*(I2h+2*a+a*a/2)<11
assert 11**3<37**2 and PHI**3*37/3<400
assert qlo(F(2))>S//10
assert qlo(F(3,2))>149*S//1000

B=F(7,2)
def tail(b,c):
    return (b/(2*c)+1/(4*c*c*b))*expneg(c*b*b)
# Central integrals, relative error compared to I_G=sqrt(2*pi)/2>1.
def relative_error(w,g,t4,V):
    delta=B*B*w
    assert delta<1
    return 15*w/(4*(1-delta))+1/(4*V)+105*g*exp_upper(B**4*t4/24)/(72*(1-delta)**2)
rho=F(100)
assert relative_error(1/(2*rho),9*exp_upper(2*a)/rho,16/rho,rho/a**2)<F(46,100)
assert tail(B,F(1,2))<F(1,100)
assert tail(B,F(1,3))<F(11,100)
assert F(13,20)**2/2-F(2,3)*F(13,20)**4>=F(1,12)
assert F(1000)*F(3,20)*F(13,20)**2*expneg(rho/12)<F(2,100)
# v=an <= 2, n>=640.
R=F(N0,30)
assert relative_error(1/(4*R),1/R,1/R,F(N0**3,30))<F(1,5)
assert B<2*sqrtlo(R)
assert tail(B,F(25,72))<F(1,10)
assert tail(F(9),F(1,5))<F(1,100)
assert 2*sqrtlo(R)>9
assert 22*N0**5*expneg(F(3*N0,40))<F(1,100)
assert F(3*N0,40)>5
print("PASS scalar central and outer constants",flush=True)

# Precompute exact, downward-quantized Riemann lower integrals on y in [0,16].
# bins have width 1/20; q is decreasing.
NB=320
q=[qlo(F(i+1,20)) for i in range(NB)]
Vp=[0]
for i in range(NB):
    Vp.append(Vp[-1]+i*i*q[i])
Jp={}
for j in range(13,80):
    lo,hi=F(j,20),F(j+1,20)
    p=[0]
    for i in range(NB):
        z=sin2lo(lo*F(i,40),hi*F(i+1,40))
        p.append(p[-1]+q[i]*z)
    Jp[j]=p

# v=an in [2,32] partitioned into 1/4-wide boxes, and one infinite last box.
boxes=[(F(j,4),F(j+1,4)) for j in range(8,128)]+[(F(32),None)]
minrho=None
maxmid=F(0)
maxouter=F(0)
for vlo,vhi in boxes:
    t=max(F(40),F(N0,1)/vhi) if vhi is not None else F(40)
    amax=1/t
    ls=[max(F(0),vlo/2**h-amax) for h in range(4)]
    bins=[min(NB,down(l,20)) for l in ls]
    vloint=F(sum(Vp[i] for i in bins),8000*S)
    rholo=t*(1-amax)*vloint
    assert rholo>=100,("rho",str(vlo),str(vhi),str(rholo))
    minrho=rholo if minrho is None else min(minrho,rholo)
    # E=2 sum q_i sin^2(theta*i/2). Minkowski with a right-endpoint
    # discretization gives E >= t*C throughout this parameter box.
    # The first four layers have combined continuous q mass <=2.
    # sqrt(2)/2 < 3/4, so the discretization loss is <= 3*a*x/4.
    sm=0
    for j in range(13,80):
        xhi=F(j+1,20)
        J=F(sum(Jp[j][i] for i in bins),20*S*S)
        d=sqrtlo(J)-F(3,4)*amax*xhi
        assert d>0,("Minkowski",vlo,j)
        C=2*(1-amax)*d*d
        z=t*C
        assert z>=F(3,2)
        term=37*t*sqrthi(t)*xhi*xhi*F(1,20)*expneg(z)
        sm+=up(term,ES)
    mid=F(sm,ES)
    assert mid<F(1,4),("mid",str(vlo),str(vhi),str(mid))
    maxmid=max(maxmid,mid)
    # theta>=4a. Choose each prefix min(floor(n/2^h),floor(1.5/a)).
    # If its scaled length >= pi/4, use sum sin^2 >=3L/8.
    L=[min(vlo/2**h,F(3,2))-amax for h in range(4)]
    L=[l for l in L if 4*l>=PHI]
    C=F(3,4)*F(q[29],S)*sum(L,F(0))
    z=t*C
    assert z>=F(9,2)
    outer=400*t**4*sqrthi(t)*expneg(z)
    assert outer<F(1,10),("outer",str(vlo),str(vhi),str(outer))
    maxouter=max(maxouter,outer)
print("PASS",len(boxes),"v boxes x",len(Jp),"frequency boxes",
      "rho lower >=",down(minrho,1000),"/1000",
      "mid upper <=",up(maxmid,10**6),"/1000000",
      "outer upper <=",up(maxouter,10**6),"/1000000",flush=True)
