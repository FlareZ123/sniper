#!/usr/bin/env python3
"""Exact rational certificates for rare-continuation Gaussian stock closure."""
from fractions import Fraction as Q
from math import comb
from collections import Counter
SHOR=[1,2,4,6,8,8,9,10,11,12,13,13,14,14,15,15]
CORDERO=[
 [1,3,9,11,10,12,5,7,6,9,12,10,12],
 [2,4,10,12,10,12,5,7,6,9,12,10,12],
 [3,9,11,2,10,12,7,6,9,12,7,12,11],
 [3,9,11,10,12,3,7,9,12,7,8,12,12]]
def C(n,k):return comb(n,k) if 0<=k<=n else 0
def stock(ws,n,j):return C(n,j)-sum(C(n-k,j-1) for k in ws if k<=n)
def check_stock(ws,N):
 assert len(ws)==N+1
 for n in range(N+2):
  for j in range(n+1):
   z=stock(ws,n,j)
   assert z>=0 or (n,j,z)==(N,1,-1)
 assert stock(ws,N,0)==1 and stock(ws,N,1)==-1
 return [Q(stock(ws,N,j),C(N,j)) for j in range(N+1)]
def dominance(ws,N,r):
 return sum(stock(ws,n,1)*C(n-1,r-1) for n in range(r,N))>=C(N-1,r-1)
def verify_bridge(N,r,h,q0,M,T,U,c,d,req):
 b=Q(1,N); exponent=(r-1)**2
 assert M**r>=Q(r*(r-1)**exponent,r**exponent)
 if h==r:assert T==0
 else:assert T**r>=C(r,h+1)**r*q0**((h+1)*(r-1))
 e=Q(exponent,r)-req
 assert e>0 and (U/r)**e.denominator>=(1-q0)**e.numerator
 assert c*(1-M-T)-b*M>0 and d-(d+b)*U>0
 return c*(1-M-T)-b*M,d-(d+b)*U
SHOR_TABLE=[
 (7,6,39,598,4,551),(8,6,37,573,19,473),
 (9,7,36,553,7,377),(10,7,37,537,36,237),
 (11,8,38,523,21,143),(12,8,40,512,115,70),
 (13,9,43,502,119,26),(14,9,39,494,160,59),
 (15,10,37,487,51,97)]
CORDERO_TABLE=[
 (7,7,39,598,0,551),(8,8,35,573,0,572),
 (9,9,33,553,0,522),(10,10,31,537,0,496),
 (11,10,32,523,1,331),(12,10,33,512,1,316)]
def cordero_g(j):return Q(1) if j==0 else -Q(1,12) if j==1 else Q(3,20) if j<=10 else Q(1,12) if j==11 else Q(0)
def check():
 gs=check_stock(SHOR,15);gc=[check_stock(ws,12) for ws in CORDERO]
 for ws,N in [(SHOR,15)]+[(ws,12) for ws in CORDERO]:
  for r in range(1,7):assert dominance(ws,N,r)
 print('30 small-degree dominance tests PASS')
 for r,h,q,M,T,U in SHOR_TABLE:
  req=Q(0) if r<=13 else Q(1) if r==14 else Q(2*(r-1),r-2)
  c=min([Q(1)-Q(7,300)]+gs[2:h+1]);d=min([Q(1)-Q(7,300)]+gs[2:min(r,13)+1])
  vals=verify_bridge(15,r,h,Q(q,100),Q(M,1000),Q(T,1000),Q(U,1000),c,d,req)
  print('Shor bridge',r,'PASS',*[str(v) for v in vals])
 for j in range(13):assert all(g[j]>=cordero_g(j) for g in gc)
 for r,h,q,M,T,U in CORDERO_TABLE:
  req=Q(0) if r<=11 else Q(1);c=Q(3,20);d=Q(3,20) if r<=10 else Q(1,12)
  vals=verify_bridge(12,r,h,Q(q,100),Q(M,1000),Q(T,1000),Q(U,1000),c,d,req)
  print('Cordero bridge',r,'PASS',*[str(v) for v in vals])
 print('All exact closure certificates PASS')
if __name__=='__main__':check()
