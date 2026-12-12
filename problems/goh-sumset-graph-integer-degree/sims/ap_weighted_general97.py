#!/usr/bin/env python3
"""Finite scalar certificate for weighted progression ratio, all k>=2.
Each cap line is b(t-theta)/s, 0<=theta<=1/2; the fixed H witness
beats it at both endpoints. For p>=101 the paper uses quadratics.
"""
from collections import Counter
from fractions import Fraction as Q

def caps(p):
 for t in range(3,p):
  z=(t+1)//2
  for kind,b,sfun in (
      ('i',min((p+3-2*t-z)//3,(p+3-(5*t)//2-z)//3),lambda b:3*b+t+z-3),
      ('ii',(p+3-2*t)//5,lambda b:5*b+t-3),
      ('iii',(p+3-2*t-z)//4,lambda b:4*b+t+z-3),
      ('v',min((p+3-2*t)//4,(p+3-(5*t)//2)//4),lambda b:4*b+t-3)):
   if b>=2:yield kind,b,t,sfun(b)

def check(p):
 t=(p+6)//7;b=(p+1)//2-2*t+1;s=p-2*t+1
 assert 1<=t<=b and s>0
 count=Counter()
 for kind,x,y,z in caps(p):
  assert b*t*z>x*y*s,(p,kind,x,y,z,0)
  assert b*(2*t-1)*z>x*(2*y-1)*s,(p,kind,x,y,z,'half')
  count[kind]+=1
 return count

if __name__=='__main__':
 total=Counter()
 for p in range(29,101,2):total.update(check(p))
 print('tested',total,'bad 0')
 # Each large-order upper bound has slope less than 3/70 and is below
 # 3p/70 at p=101. p/32+1/3 already works at p=29.
 slopes_and_intercepts=[(Q(2,51),Q(6,51)+Q(7,30)),(Q(1,29),Q(3,29)+Q(3,10)),(Q(1,31),Q(3,31)+Q(1,5)),(Q(5,132),Q(35,264)+Q(33,128))]
 for a,b in slopes_and_intercepts:assert a<Q(3,70) and a*101+b<Q(303,70)
 assert Q(29,32)+Q(1,3)<Q(87,70)
