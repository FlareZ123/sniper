#!/usr/bin/env python3
# Run LocalFour105.cpp, redirect output to LocalFour105.out, then run this script.
from math import comb
from fractions import Fraction as F
import sys

def exp_upper(x):
 assert 0<=x<1
 return 1+x+x*x/(2*(1-x))
K=[F(0)]*16;W=K.copy()
for line in open(sys.argv[1] if len(sys.argv)>1 else 'LocalFour105.out'):
 C,M,a,mult,N,D=map(int,line.split());assert 0<=4*N<=D and mult>0
 x=F(1,3)-F(4*N,3*D)
 w=F(mult,(M+1)*comb(M,a));W[C]+=w
 K[C]+=w*(x-x*x/2+x*x*x/3)
assert W==[1]*16
f,g,h,s=F(1021,1000),F(201,200),F(1079,1000),F(41,40)
for C in range(1,16):
 j=C.bit_count();p=F(0)
 for sp in range(16):
  for cross in range(16):
   if cross&~C:continue
   if any((sp>>i&1) and (sp>>(2+l)&1) and (cross>>(2*i+l)&1) for i in range(2) for l in range(2)):
    p+=F(1,(5+j)*comb(4+j,sp.bit_count()+cross.bit_count()))
 fc=f*g**(j-1)
 assert exp_upper(K[C])<=fc
 if j<4:
  assert F(9,8)**(4*p.numerator) >= (fc**2*h*s**(j-1))**p.denominator
 print(C,'cycles',j,'p',p,'K',float(K[C]))
print('PASS: exact neighbourhood bounds and net C4 gains')
