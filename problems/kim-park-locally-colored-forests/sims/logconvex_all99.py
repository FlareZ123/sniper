#!/usr/bin/env python3
"""Exact rational constants for uniform m>=3 log-convexity proof."""
from fractions import Fraction as Q
from math import factorial

def lo(x,K=16):
    assert x>=0
    return sum((x**j/Q(factorial(j)) for j in range(K+1)),Q(0))
def hi(x,K=16):
    assert 0<=x<K+2
    return lo(x,K)+x**(K+1)/Q(factorial(K+1))/(1-x/Q(K+2))
R=Q(27,100); U=Q(4,5); u0=Q(13,20); V=Q(47,100)
F=(Q(1),Q(1),Q(2),Q(5),Q(14),Q(985,2))
T=(Q(0),Q(1),Q(1),Q(3),Q(8),Q(915,4))
# Majorants F(.2)<=1.5, T(.2)<=.35, first four exact for m>=3 (t_4=8).
assert sum(F[j]*Q(1,5)**j for j in range(6))==Q(3,2)
assert sum(T[j]*Q(1,5)**j for j in range(6))==Q(7,20)
assert Q(6,5)*R**2/Q(1,5)<1

def H(c,r):
    return sum(c[j]*(sum(r**(j*k)/k for k in range(2,5))+r**(5*j)/(5*(1-r**j))) for j in range(1,6))
def Hp(c,r):
    return sum(j*c[j]*r**(2*j)/(1-r**j) for j in range(1,6))
h=Q(49,1000); a=Q(53,1000); hp=Q(119,1000); ap=Q(136,1000)
assert H(T,R)<h and H(F,R)<a and Hp(T,R)<hp and Hp(F,R)<ap
assert R*hi(hi(u0+h)-1+a)<U
assert U**2-u0**2<V**2
assert Q(7,5)*V<Q(3,2)
assert Q(7,5)-Q(7,5)**3*V**2/6>1/U
Y0=Q(19,10); Y1=Q(47,20); E=Q(223,100); J=Q(1051,1000)
assert lo(u0)>Y0 and hi(U+h)<Y1 and hi(U)<E and hi(h)<J
# Perturbation bound from phi_m(0,T), normalized by phi_infty(0,Re T) for Re T>=0.
D=Q(59,50) # use 1.182 rather than 1.18 below if needed
D=Q(591,500)
assert hi(E*(J-1)+a)<D
assert D*(E*J*hp+ap)<Q(491,1000)
# |exp(u+iv)-1| bound and exp tail at m>=3.
A=Q(71,50)
assert (E-1)**2+E*V**2<A*A
Tail=hi(A)-sum(A**j/Q(factorial(j)) for j in range(4))
assert Tail<Q(233,1000)
assert Tail/lo(Y0-1)<Q(95,1000)
assert 1/hi(E*V**2/2)>Q(78,100)
# Re>=u0, v<=V: lower magnitude and positive real part for phi(z,T).
assert Q(78,100)-Q(95,1000)-(D-1)>Q(491,1000)
assert Q(78,100)*(1-(E*V)**2/2)>Q(95,1000)+D-1
# Real u>=0, v=0: easier lower bound and positive real part.
assert 1-Q(233,1000)-(D-1)>Q(491,1000)
# Real -U<=u<0: no normalization needed. Derivative/difference monotone in u.
assert 1/hi(U)>Q(44,100)
An=Q(56,100)
Tn=hi(An)-sum(An**j/Q(factorial(j)) for j in range(4))
assert Tn<Q(5,1000)
assert 1/hi(An)-Tn>Q(56,100)
Dn=hi(J-1+a)
assert Dn-1<Q(111,1000)
assert Dn*(J*hp+ap)<Q(291,1000)
assert Q(56,100)-Q(111,1000)>Q(291,1000)
# Phase boundary: sin(jv-alpha)/v lower bounds, where 5/4<=alpha/v<=7/5.
def L(j):
    if j==0:return -Q(7,5)
    if j==1:return -Q(2,5)
    return max(-(j-Q(5,4)), j-Q(7,5)-(j-Q(5,4))**3*V**2/6)
assert all(L(j)>0 for j in range(2,7))
assert all(L(j)<0 for j in range(7,30))
# d_s derangement fractions; h_s(r) in [d_s,d_s+epsilon].
eps=Q(11,200)
assert hi(a)<1+eps

def d(s):return sum(Q((-1)**k,factorial(k)) for k in range(s+1))
def phase(m):
    return sum(L(j)*(Y0 if L(j)>=0 else Y1)**j/Q(factorial(j))*(d(m-j) if L(j)>=0 else min(1+eps,d(m-j)+eps)) for j in range(m+1))
for m in range(3,8):
    assert phase(m)>0,(m,float(phase(m)))
# For m>=8, j=2..6: m-j>=2 => d>=1/3; j=0,1: d<=3/8.
# For all j>=7 use h<=1+eps. Evaluate first 9 terms; rest crude -j lower via factorial tail.
Ntail=16
phase_lower = -(Q(3,8)+eps)*(Q(7,5)+Q(2,5)*Y1)
phase_lower += sum(L(j)*Y0**j/Q(3*factorial(j)) for j in range(2,7))
phase_lower += (1+eps)*sum(L(j)*Y1**j/Q(factorial(j)) for j in range(7,Ntail))
# sin(jv-alpha)>=-jv so remainder >= -sum jY1^j/j!
phase_lower -= (1+eps)*Y1**Ntail/Q(factorial(Ntail-1))/(1-Y1/Ntail)
assert phase_lower>0,float(phase_lower)
# rho lower via trial u=.55 at x=.235.
rlo=Q(47,200); rhi=Q(1,4); uc=Q(11,20)
assert rlo*hi(hi(uc+H(T,rlo))-1+H(F,rlo))<uc
# rho upper: m=3 lower with H>=r^2/2+r^3/3, F(r^k)>=1+r^k.
hlo=rhi*rhi/2+rhi**3/3
p2=1+rhi*rhi; p3=1+rhi**3
# convex lower bound function at u*=.57, tangent min over [0,U].
us=Q(57,100)
Ylo=lo(us+hlo); Yhi=hi(us+hlo)
hv=rhi*(Ylo**3+3*p2*Ylo+2*p3)/6-us
hdl=rhi*(Ylo**3+p2*Ylo)/2-1
hdh=rhi*(Yhi**3+p2*Yhi)/2-1
assert hv+min(0,-U*hdh,U*hdl)>0
# h'_x(U)>0 for all x>=rlo via phi3; e^U lower, F2>=1.
assert rlo*(lo(U)**3+lo(U))/2>1
# Imaginary-part and uniform derivative constants on positive slit.
assert R*hi(Y1-1+a)*(Y1*Y1+Y1)/2<5
assert Q(44,100)*(1-U**2/6)>Q(1,3)
assert R/10>Q(12,80)**2
# Coefficients moment determinant and contour error. rho in (47/200,1/4), R=.27.
assert rhi*(1+Q(4,64))<R
assert rlo/R>Q(4,5)
assert Q(4,5)>Q(80,100)**2
assert Q(4,5)**2>Q(1,2)
assert hi(Q(5))<160
N=750
assert 54*2*16000**2*N**5*Q(25,27)**(N-1)<1
assert (1+Q(1,N))**5*Q(25,27)<1
print('all uniform analytic rational constants PASS, cutoff',N,'phase margin',float(phase_lower))
