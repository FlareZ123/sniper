"""Exact O-sequence safe intervals; generate the input for Agent32 LC envelope."""
from fractions import Fraction as F
from math import comb
Q=4096
def bound(d,b):
 if b==0:return F(0)
 w=[comb(j+4,4)*b**j*Q**(d-1-j) for j in range(d)]
 S=sum(w);A=sum(j*x for j,x in enumerate(w));B=sum(j*(j+1)*x for j,x in enumerate(w));u=F(A,S);v=F(B,A);m=min(u,v/2)
 return m*(v-m)
def safe(d,a,b):return bound(d,b)<d+F(Q*Q,(Q-a)**2)
for d in range(43,51):
 a=2730
 # z<=2/3 is strictly safe by untruncated negative-binomial size-biased bound.
 assert F(a,Q)<=F(2,3) and d>40
 while a+16<Q and safe(d,a,a+16):a+=16
 while a+1<Q and safe(d,a,a+1):a+=1
 # High-axis bound z>=949/1024 is inherited from Agent44.
 b=3796
 while b-16>a and safe(d,b-16,b):b-=16
 while b-1>a and safe(d,b-1,b):b-=1
 print(d,a,b)
