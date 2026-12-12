#!/usr/bin/env python3
"""Exact standard-library certificate: b=5 reference-neighborhood mixture frontier."""
from fractions import Fraction as Q
from math import comb
from functools import lru_cache
D=10**8

def C(n,k):return comb(n,k) if 0<=k<=n else 0
@lru_cache(None)
def H(n,k,h):return Q(C(n-k,h),C(n,h))
@lru_cache(None)
def F(M,d,k):
 r=k//2;s=k-r;z=C(M-r,d)+C(M-s,d)
 return Q(z-C(M-k,d),C(M,d)),Q(z,2*C(M,d))

def dense(M,e,w,d,A):
 for k in range(2,min(M-1,A-e)+1):
  f,g=F(M-1,d,k)
  if e+k+(M-k)*(f-Q(w,M)*(f-g))<A+1:return True
 return False

def star(M,e,d,A):
 W=Q(M-d+1,2)-Q(1,2**(d-1))
 return e+M-(-(-W.numerator//W.denominator))<=A

def joint(M,e,w,d,A):
 P=M-d;r=d//2;s=d-r
 for k in range(min(P,A-e-d)+1):
  if k==P:return True
  x=k//2;y=k-x
  mx=max(H(d,r,h)*H(P-1,x,d-h)+H(d,s,h)*H(P-1,y,d-h) for h in range(max(1,d-P+1),d+1))
  z=Q(P-k,P)*((P-1)*mx-max(0,w-d-1)*mx/2)
  if e+d+k+z<A+1:return True
 return False

# (n,e,d): theta, lambda, weighted color allocations (rT,bT,rX,bX,integer weight)
WIT={
 (44,2,7):(252876,6549896,[(1,1,8,7,17366616),(2,1,6,7,41152529),(3,2,5,6,11536899),(4,3,5,6,2496047),(7,0,0,9,27447909)]),
 (42,2,7):(257716,6298918,[(1,1,7,7,17233429),(2,1,6,7,41756296),(3,2,5,6,12737120),(4,3,4,5,2377032),(7,0,0,9,25896123)]),
 (40,2,7):(247454,5727231,[(1,1,7,7,36400230),(2,2,6,6,30513273),(3,2,5,6,2841260),(4,3,4,5,6894381),(7,0,0,8,23350856)]),
 (39,2,6):(0,0,[(5,1,0,8,72869404),(6,0,0,9,27130596)]),
 (39,2,7):(279588,6139381,[(1,1,7,6,38020170),(2,2,6,5,29621750),(4,3,4,5,7367725),(7,0,0,8,24990355)]),
 (37,2,6):(0,0,[(5,1,0,8,74871502),(6,0,0,9,25128498)]),
 (37,2,7):(315258,6326960,[(1,1,6,6,40436810),(2,2,5,5,28328292),(4,3,3,4,5483219),(7,0,0,8,25751679)]),
 (35,2,6):(0,0,[(5,1,0,7,73533656),(6,0,0,8,26466344)]),
 (35,2,7):(296122,5532915,[(1,1,6,6,37238939),(2,2,5,5,29658135),(3,2,4,5,4243800),(4,3,3,4,6132519),(7,0,0,7,22726607)]),
 (33,2,6):(0,0,[(5,1,0,7,76806653),(6,0,0,7,23193347)]),
 (31,2,6):(0,0,[(5,1,0,6,74420225),(6,0,0,7,25579775)]),
 (34,2,7):(0,0,[(6,1,0,6,79138173),(7,0,0,7,20861827)]),
 (32,2,7):(388663,6091518,[(1,1,5,5,41399887),(2,2,4,4,20322596),(3,2,3,4,9710107),(4,3,2,3,3659404),(7,0,0,6,24908006)]),
 (29,0,6):(0,0,[(5,1,0,6,74420225),(6,0,0,7,25579775)]),
 (27,0,6):(0,0,[(5,1,0,5,72492874),(6,0,0,6,27507126)]),
 (25,0,6):(0,0,[(5,1,0,5,76936763),(6,0,0,5,23063237)]),
 (23,0,6):(1031957,0,[(1,1,4,4,48624515),(2,2,3,3,8196500),(3,2,2,3,15026496),(6,0,0,5,28152489)])
}

def mixture(n,e,d,A,w):
 key=(n,e,d)
 if key not in WIT:return False
 theta,lam,wt=WIT[key];M=n-e;p=M-d
 assert lam>=0 and sum(z for *_,z in wt)==D
 for r,s,x,y,z in wt:
  assert min(r,s,x,y)>=0 and r+s<=d and x+y<=p and z>0
  assert e==2 or r+x>0 and s+y>0
 def cost(g,h,j,a,r,s,x,y):
  k=r+s if g==0 else x+y;m=d if g==0 else p
  if k==m:return Q(1)
  T=d-(g==0);X=p-(g!=0)
  R=H(T,r,h)*H(X,x,j);B=H(T,s,h)*H(X,y,j)
  f=(R+B)/2 if a else R+B-H(T,r+s,h)*H(X,x+y,j)
  return Q(k,m)+Q(m-k,m)*f
 def bound(g,h,j,a):
  cross=j if g==0 else -h
  return (sum(z*cost(g,h,j,a,r,s,x,y) for r,s,x,y,z in wt)+theta*cross+lam*a)/D
 status=range(2) if w else (0,)
 T=max(bound(0,h,j,a) for h in range(1,d) for j in range(max(1,d-h),p+1) for a in status)
 X=max((bound(1,h,j,a) for h in range(1,d+1) for j in range(max(0,d-h),p-1) for a in status),default=Q(0))
 U=max(bound(2,d,0,a) for a in status)
 val=e+d*T+(p-1)*X+U-Q(lam*w,D)
 assert val<A+1,(key,val,A)
 return True

def run():
 used=set();remaining=[]
 for n in range(12,50):
  A=3*(n-1)//5;bad=[]
  for e,w in ((0,0),(2,3)):
   M=n-e;miss=[]
   for d in range(2,M):
    if dense(M,e,w,d,A) or star(M,e,d,A) or joint(M,e,w,d,A):continue
    if mixture(n,e,d,A,w):used.add((n,e,d));continue
    miss.append(d)
   if miss:bad.append((e,miss))
  print(n,bad)
  if bad:remaining.append((n,bad))
 assert used==set(WIT)
 assert not any(n>=35 or n in (31,33) for n,_ in remaining)
 assert not any(n>=25 and any(e==0 for e,_ in b) for n,b in remaining)
 print('PASS: b=5 all n>=35 (combine prior n>=50), plus 31,33; direct branch n>=25; exact mixtures',len(used))
if __name__=='__main__':run()
