#!/usr/bin/env python3
"""Exact scalar certificate for the all-subcubic cycle-charging theorem."""
from SigmaSubcubic105 import *
H=[{U:(1,-2,1),((3334,3333,3333,0),):(0,2,-2),
    ((5000,5000,0,0),):(0,0,1)}]
for _ in range(3): H.append(next_types(H[-1]))
f01,f11,f12,f22,f23=F(21,20),F(1023,1000),F(77,76),F(10071,10000),F(237,236)
for i,j,f in [(0,1,f01),(1,1,f11),(1,2,f12),(2,2,f22),(2,3,f23)]:
    k=log_upper_integral(H[i],H[j]);assert exp_upper(k)<f
    print('radii',i,j,'integral',k,'factor',f)
B=F(256,243)/f23**3;A=F(27,16)*f23
C4=F(9,8)*(f23/f01)**2*min((f23/f12)**2,f23/f11)*(f23/f22)**2
C6cubed=F(33,32)**2*(f23/f12)**6*(f23/f22)**3
assert C4>1 and 0<C6cubed<1
assert B*B*C6cubed>F(26,25)**2
assert A>F(5,3)
assert F(26,25)**22>F(151,100)**2
assert F(8,3)**7>906 and F(8,3)**9>3600
assert F(1,36)-1/(24*F(151,100))==F(1,5436)
assert F(1,36)-1/(24*F(5,3))==F(1,360)
print('C4',C4,'C6^3',C6cubed,'B^2*C6^3',B*B*C6cubed)
print('PASS: all exact cycle-charging inequalities')
