#!/usr/bin/env python3
"""Exact rational certificate for the limiting rooted-tree/forest ratio bound."""
from fractions import Fraction as Q
from math import comb
b2 = sum((Q(1), Q(1,16), Q(2,16**2), Q(5,16**3), Q(14,16**4)))
b3 = sum((Q(1), Q(1,64), Q(2,64**2), Q(5,64**3), Q(14,64**4)))
tail = sum((Q(1,4**k)/k for k in range(2,6)), Q(0))
assert b2 == Q(35119,32768) and b2 > Q(107,100)
assert b3 == Q(8523943,8388608) and b3 > Q(203,200)
assert tail == Q(289,7680) and tail > Q(3,80)
power=[Q(0)]*8
for j in range(8): power[j]+=Q(comb(7,j),24)
for j in range(4): power[j]+=Q(107*comb(3,j),800)
for j in range(2): power[j]+=Q(293*comb(1,j),2400)
for j in range(3): power[j]-=Q(comb(2,j))
power[0]+=1
assert power==[Q(119,400),Q(-237,200),Q(221,800),Q(3821,2400),Q(35,24),Q(7,8),Q(7,24),Q(1,24)]
def affine_compose(c,a,b):
 out=[Q(0)]*len(c)
 for k,v in enumerate(c):
  for j in range(k+1): out[j]+=v*comb(k,j)*a**(k-j)*b**j
 return out
def to_bernstein(q):
 out=[]
 for j in range(8):
  low=sum((out[i]*comb(7,i)*comb(7-i,j-i)*(-1)**(j-i) for i in range(j)),Q(0))
  out.append((q[j]-low)/comb(7,j))
 return out
def from_bernstein(b):
 out=[Q(0)]*8
 for i,v in enumerate(b):
  for j in range(i,8): out[j]+=v*comb(7,i)*comb(7-i,j-i)*(-1)**(j-i)
 return out
all_coeffs=[]
for j in range(3):
 q=affine_compose(power,Q(j,3),Q(1,3))
 b=to_bernstein(q)
 assert from_bernstein(b)==q and all(v>0 for v in b)
 all_coeffs.append(b)
expected=[
[Q(119,400),Q(27,112),Q(28139,151200),Q(10877,81000),Q(149363,1701000),Q(14453,291600),Q(285973,12247200),Q(18613,1312200)],
[Q(18613,1312200),Q(184409,36741600),Q(237029,18370800),Q(1968139,45927000),Q(4643711,45927000),Q(7180631,36741600),Q(6163349,18370800),Q(279941,524880)],
[Q(279941,524880),Q(4477507,6123600),Q(575513,583200),Q(4464389,3402000),Q(139483,81000),Q(56279,25200),Q(48163,16800),Q(1459,400)]]
assert all_coeffs==expected
assert Q(7,12)>Q(3,20)
assert 1+Q(1,12)+Q(1,80)+Q(1,448)>Q(35,32)
assert 1-Q(14,16)+Q(9,16**2)==Q(41,256)>0
print("PASS: exact lower sums, all 24 Bernstein coefficients, and polynomial identities.")
