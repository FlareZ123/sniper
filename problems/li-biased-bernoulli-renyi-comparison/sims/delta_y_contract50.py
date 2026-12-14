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
print("PASS: exact 3-minor Δ–Y identity and strict closure margins")
