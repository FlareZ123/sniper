#!/usr/bin/env python3
"""Exact integer interval certificate for the parabolic nonnegative obstacle.
Requires Python 3 and NumPy (int64 arithmetic only).
No floating point is used in acceptance.
"""
from math import isqrt
import numpy as np

D = 256                     # cells [i/D,(i+1)/D]
Q = 1 << 24                 # integer fixed-point scale
N = 4*D
END = 12*D
CUT = 27*D//8
BATCH = 128

def ceildiv(a,b):
    return -((-a)//b)

def scaled_root(n,d):
    assert n >= 0 and d > 0
    return isqrt(n//d)

# W(u/2) and (1+u^2/4)^(-5/2), at u=m/D.
def wt(m,p):
    return scaled_root(Q*Q*(2*D)**(2*p), ((2*D)**2+m*m)**p)

w3=np.array([wt(m,3) for m in range(END+N+1)],dtype=np.int64)
w5=np.array([wt(m,5) for m in range(END+N+1)],dtype=np.int64)

def s_floor(m):
    return scaled_root(Q*Q*(m*m+D*D),D*D)

def v_bounds(m):
    z=scaled_root(Q*Q*(m*m+2*D*D)**2,D*D*(m*m+4*D*D))
    t=Q*m//D
    return (z-t)//2,ceildiv(z+1-t,2)

def vp_upper(m):
    z=scaled_root(Q*Q*m*m*(m*m+6*D*D)**2,(m*m+4*D*D)**3)
    return ceildiv(z+1-Q,2)

v0=np.array([v_bounds(m)[0] for m in range(END+1)],dtype=np.int64)
v1=np.array([v_bounds(m)[1] for m in range(END+1)],dtype=np.int64)
S0=np.array([s_floor(m) for m in range(N+1)],dtype=np.int64)
vp1=np.array([vp_upper(m) for m in range(CUT+1)],dtype=np.int64)

# Every cell rectangle uses extrema of sum, difference and absolute difference.
def box(first,last):
    i=np.arange(first,last,dtype=np.int64)[:,None]
    j=np.arange(N,dtype=np.int64)[None,:]
    slo=i+j
    shi=slo+2
    d=i-j
    dhi=d+1
    tlo=np.maximum(0,np.abs(d)-1)
    thi=np.abs(d)+1
    return slo,shi,dhi,tlo,thi

def kernels(first,last,derivative=False):
    a,b,dhi,c,d=box(first,last)
    # K=(x+y)W((x-y)/2)-|x-y|W((x+y)/2) >=0.
    lo=np.maximum(0,(a*w3[d]-d*(w3[a]+1))//D)
    hi=ceildiv(b*(w3[c]+1)-c*w3[b],D)
    assert np.all(lo<=hi)
    assert np.all(hi<=16*Q+1)
    if not derivative:
        return lo,hi
    # Lower bound on ordinary K_x off the diagonal:
    # W(d/2)-3(x+y)(x-y)W5(d)/4
    # -sgn(x-y)W(s/2)+3|x-y|(x+y)W5(s)/4.
    term=np.where(dhi>=0,b*dhi*(w5[c]+1),a*dhi*w5[d])
    sign_upper=np.where(dhi>0,w3[a]+1,-w3[b])
    kx=w3[d]-ceildiv(3*term,4*D*D)-sign_upper+(3*c*a*w5[b])//(4*D*D)
    assert np.all(np.abs(kx)<=27*Q)
    return lo,hi,kx

# For the relaxed minimizer on [0,4], F=(v-KF/8)_+/S.
# K>=0 makes this map antitone. Start with 0<=F<=v/S.
K0,K1=kernels(0,N)
lo=np.zeros(N,dtype=np.int64)
hi=np.minimum(Q//2,ceildiv(np.maximum(0,v1[:N])*Q,S0[:N]))
den=8*D*Q
# Dot products are bounded by N*(16Q+1)*(Q/2)<2^63.
assert N*(16*Q+1)*(Q//2)<2**63
for _ in range(40):
    newlo=(np.maximum(0,v0[1:N+1]-ceildiv(K1@hi,den))*Q)//(S0[1:]+1)
    newhi=ceildiv(np.maximum(0,v1[:N]-(K0@lo)//den)*Q,S0[:N])
    lo=np.maximum(lo,newlo)
    hi=np.minimum(hi,newhi)
    assert np.all((0<=lo)&(lo<=hi)&(hi<=Q//2))

# Moment m=int xF dx. Use x endpoints (a.e. bounds).
mlo=int(np.arange(N,dtype=np.int64)@lo)
mhi=int(np.arange(1,N+1,dtype=np.int64)@hi)
mden=D*D*Q
assert 20*mlo>3*mden                    # m>3/20
assert 5*mhi<mden                       # m<1/5

# F>0 at x=3 (whole cell). H=v-KF/8=S F there.
assert int(lo[3*D])>0

# Strict negativity H' on [0,27/8], excluding only diagonal null sets.
# For signed K_x lower bounds, pair positive entries with F_lo,
# negative entries with F_hi. Sums are exact signed int64.
assert N*27*Q*(Q//2)<2**63
hpmax=-Q
for first in range(0,CUT,BATCH):
    last=min(CUT,first+BATCH)
    _,_,kx=kernels(first,last,True)
    integ=(np.maximum(0,kx)@lo+np.minimum(0,kx)@hi)//den
    hp=vp1[first+1:last+1]-integ
    hpmax=max(hpmax,int(hp.max()))
assert 500*hpmax < -Q                   # H'<-1/500

# Strict negativity H on [27/8,12]. The analytic tail handles x>=12.
hmax=-Q
for first in range(CUT,END,BATCH):
    last=min(END,first+BATCH)
    kl,_=kernels(first,last)
    h=v1[first:last]-(kl@lo)//den
    hmax=max(hmax,int(h.max()))
assert 100000*hmax < -Q                 # H<-1/100000

# C_p=2 int vF at a complementary solution.
clo=2*int(v0[1:N+1]@lo)
chi=2*int(v1[:N]@hi)
cden=D*Q*Q
assert 1000*clo>190*cden
assert 1000*chi<197*cden

print("PASS exact parabolic obstacle certificate")
print("m interval numerators",mlo,mhi,"den",mden)
print("C_p interval numerators",clo,chi,"den",cden)
print("max H' upper",hpmax,"/",Q)
print("max H upper",hmax,"/",Q)
print("F(3) lower",int(lo[3*D]),"/",Q)
