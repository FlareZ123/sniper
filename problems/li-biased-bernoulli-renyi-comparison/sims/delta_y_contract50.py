#!/usr/bin/env python3
"""Exact symbolic positive-minor decomposition for the K4 triangle 3sum."""
from fractions import Fraction as Q
g=Q(45,64);e=Q(5,16)
# 3sum K4 side states: A_K=g^3, B_K=3*g*e^2, C_K(t)=g^2*e.
# General second-side state variables A,B,D1,D2,D3.
# LHS coefficients indexed A,B,D1,D2,D3.
lhs=[3*g*e*e,g**3,g*g*e,g*g*e,g*g*e]
# RHS: a Z(N\T)+b Z(N\{t1,t2})+c Z(N\{t3})
# Z(N\T)=A
# Z(N\{t1,t2})=e A+g D3
# Z(N\{t3})=e^2 A+g e(D1+D2)+g^2 B
a=g*e*e;b=g*e;c=g
rhs=[a+b*e+c*e*e,c*g*g,c*g*e,c*g*e,b*g]
assert lhs==rhs,(lhs,rhs)
theta=a+b+c
assert theta==Q(16245,16384)<1
assert 2*g*g==Q(2025,2048)<1
assert 2*g**4<g*g
# K4 external 3-spoke rank3 with common triangle T
# internal one-contraction case has two external columns forming a full
# basis of surviving 2-dimensional triangle span, so gluing replaces
# two triangle labels, yielding a minor of the opposite component.

# The inverse Y–Δ exchange is dual Δ–Y. Its three contraction-minor
# coefficients are eta*gamma^2, eta*gamma, eta, with sum <1.
dual_theta=e*(1+g+g*g)
assert dual_theta==Q(45005,65536)<1
# Exact exhaustive K4 minor check also for the swapped weight pair.
from itertools import combinations
edges=[(i,j) for i in range(4) for j in range(i+1,4)]
cols=[(1<<i if i<3 else 0)^(1<<j if j<3 else 0)
      for i,j in edges]
def rank(mask):
    piv=[0]*3
    for i,c in enumerate(cols):
        if mask>>i&1:
            v=c
            while v:
                j=v.bit_length()-1
                if piv[j]:v^=piv[j]
                else:piv[j]=v;break
    return sum(bool(v) for v in piv)
ranks=[rank(m) for m in range(64)]
for aa,bb in ((g,e),(e,g)):
    n=0
    for C in range(64):
        avail=63^C
        R=avail
        while True:
            m=R.bit_count();k=ranks[C|R]-ranks[C]
            bcnt=0;B=R
            while True:
                if B.bit_count()==k and ranks[C|B]-ranks[C]==k:
                    bcnt+=1
                if B==0:break
                B=(B-1)&R
            val=bcnt*aa**k*bb**(m-k)
            bound=Q(1) if m==0 else g if m==1 else g*g
            assert val<=bound,(aa,bb,C,R,val,bound)
            n+=1
            if R==0:break
            R=(R-1)&avail
    assert n==3**6==729
print("PASS: both Δ–Y and Y–Δ exact coefficient contractions; 729 K4 minors in each weight orientation")

