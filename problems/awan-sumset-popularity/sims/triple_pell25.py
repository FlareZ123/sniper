#!/usr/bin/env python3
"""Exact symbolic certificate for the rational-linear triple obstruction.
Requires SymPy. No finite search is used as a proof of the theorem.
"""
import sympy as S

A, B, C, z = S.symbols("A B C z")
p = S.Matrix([1-A, -2*B, -C])
q = S.Matrix([-A, -2*B, 1-C])
M0 = p*p.T + q*q.T
N = S.Matrix([[0,0,1],[0,-2,0],[1,0,0]])
M = M0 + z*N
J = S.Matrix([[0,0,S.Rational(1,2)],
              [0,-S.Rational(1,4),0],
              [S.Rational(1,2),0,0]])
H = S.Matrix([A,2*B,C])
detH = A*C-B*B
def eq(x,y):
    assert S.factor(x-y) == 0, (x,y)

eq(M.det(),2*z*(z*z+(4*detH-2*(A+C))*z-(A+C-1)**2+4*B*B))
tr = S.trace(J*M)
dt = (tr**2-S.trace(J*M*J*M))/2
gg = (H.T*J*M*J*H)[0]
aa = (H.T*J*M*J*M*J*H)[0]
t,k=S.symbols("t k")
u=t*t; s=1+u
L=1+(4*k-1)*u; R=1+k*(u-1)
av=(2*k*u+2*k*t-t+1)/s
cv=(2*k*u-2*k*t+t+1)/s
sub={A:av,C:cv,z:L/s,B**2:L*R/s**2}
def subf(x): return S.factor(S.expand(x).subs(sub))
eq(subf(detH),k)
eq(subf(M.det()),0)
hi=(3+u-4*k)/s
eq((M0[0,0]*M0[2,2]-(M0[0,2]+z)**2).subs({A:av,C:cv,z:hi}),8*(2*k-1)*R*L/s**3)
Tr=8*k*u+4*k-3*u-1
Dt=(2*k-1)*L
G=4*k*k*u+4*k*k-k*u-3*k+1
An=16*k**3*u*u+32*k**3*u+16*k**3-8*k*k*u*u-36*k*k*u-20*k*k+k*u*u+18*k*u+9*k-3*u-1
eq(subf(tr),Tr/(2*s)); eq(subf(dt),Dt/(2*s))
eq(subf(gg),G/(2*s)); eq(subf(aa),An/(4*s*s))
Wn=-(12*k*u+8*k-3*u-1)
Zn=16*s*G-Wn**2
Bn=G*Tr*An-2*s*Dt*G**2-An**2
Qn=Wn*(G*Tr-2*An)-8*s*G**2
F1=20*k*u+16*k-9*u-7
F2=16*k*k*u*u-8*k*u*u+24*k*u+16*k+u*u-10*u-7
F3=16*(2*u+1)**2*k*k+(-48*u*u-24*u+8)*k+9*u*u-2*u-7
eq((Wn**2-Zn)**2*Bn-Zn*Qn**2,L*G**2*F1*F2*F3)
eq(S.discriminant(F3,k),512*s**3)
v=S.symbols("v")
kv=(v-2)*(3*v-2)/(8*(v-1)**2)
eq(F3.subs({k:kv,t*t:v*v/2-1}),0)
eq(L.subs({k:kv,t*t:v*v/2-1}),v*v*(2-v)**2/(4*(v-1)**2))
eq(R.subs({k:kv,t*t:v*v/2-1}),v*v*(3*v*v-8*v+8)/(16*(v-1)**2))
# Direct modular polynomial identity, as in Lean.
n,T,W,x,y=S.symbols("n T W x y")
a=2*n*(n+T); b=T*W
aa=6*n*n-2*T*n; bb=4*n*W; cc=6*n*n+2*T*n
ll=a*x+b*y
eq(b*b*(aa*x*x+bb*x*y+cc*y*y),
   (-2*n*T*(4*n*n+n*T+T*T)*(W*W-8*n*n)+8*n**3*(3*n-T)*(T*T+n*n))*x*x
   +ll*((bb*b-2*cc*a)*x+cc*ll))
print("PASS: exact Gram, invariant, compatibility, discriminant, and modular identities")
